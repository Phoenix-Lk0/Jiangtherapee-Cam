#include <android/sharedmem.h>
#include <android/log.h>
#include <sys/prctl.h>
#include <signal.h>
#include <sys/mman.h>
#include <sys/socket.h>
#include <sys/un.h>
#include <sys/stat.h>
#include <fcntl.h>
#include <unistd.h>
#include <cmath>
#include <algorithm>
#include <dlfcn.h>
#include <array>
#include <cstring>
#include <memory>
#include <stdexcept>
#include <string>

#include "litert/c/litert_compiled_model.h"
#include "litert/c/litert_environment.h"
#include "litert/c/litert_model.h"
#include "litert/c/litert_options.h"
#include "litert/c/litert_tensor_buffer.h"

namespace {
// Resolve the standalone runtime privately. Its library also exports Interpreter
// JNI methods, which must continue to resolve to the app's existing runtime.
struct Runtime {
    void* library;
    decltype(&::LiteRtCompiledModelIsNonCpuFullyAccelerated) LiteRtCompiledModelIsNonCpuFullyAccelerated;
    decltype(&::LiteRtCreateCompiledModel) LiteRtCreateCompiledModel;
    decltype(&::LiteRtCreateEnvironment) LiteRtCreateEnvironment;
    decltype(&::LiteRtCreateManagedTensorBufferFromRequirements) LiteRtCreateManagedTensorBufferFromRequirements;
    decltype(&::LiteRtCreateModelFromFd) LiteRtCreateModelFromFd;
    decltype(&::LiteRtCreateOptions) LiteRtCreateOptions;
    decltype(&::LiteRtDestroyCompiledModel) LiteRtDestroyCompiledModel;
    decltype(&::LiteRtDestroyEnvironment) LiteRtDestroyEnvironment;
    decltype(&::LiteRtDestroyModel) LiteRtDestroyModel;
    decltype(&::LiteRtDestroyOptions) LiteRtDestroyOptions;
    decltype(&::LiteRtDestroyTensorBuffer) LiteRtDestroyTensorBuffer;
    decltype(&::LiteRtGetCompiledModelInputBufferRequirements) LiteRtGetCompiledModelInputBufferRequirements;
    decltype(&::LiteRtGetCompiledModelOutputBufferRequirements) LiteRtGetCompiledModelOutputBufferRequirements;
    decltype(&::LiteRtGetMainModelSubgraphIndex) LiteRtGetMainModelSubgraphIndex;
    decltype(&::LiteRtGetModelSubgraph) LiteRtGetModelSubgraph;
    decltype(&::LiteRtGetNumSubgraphInputs) LiteRtGetNumSubgraphInputs;
    decltype(&::LiteRtGetNumSubgraphOutputs) LiteRtGetNumSubgraphOutputs;
    decltype(&::LiteRtGetRankedTensorType) LiteRtGetRankedTensorType;
    decltype(&::LiteRtGetSubgraphInput) LiteRtGetSubgraphInput;
    decltype(&::LiteRtGetSubgraphOutput) LiteRtGetSubgraphOutput;
    decltype(&::LiteRtGetTensorBufferPackedSize) LiteRtGetTensorBufferPackedSize;
    decltype(&::LiteRtLockTensorBuffer) LiteRtLockTensorBuffer;
    decltype(&::LiteRtRunCompiledModel) LiteRtRunCompiledModel;
    decltype(&::LiteRtSetOptionsHardwareAccelerators) LiteRtSetOptionsHardwareAccelerators;
    decltype(&::LiteRtUnlockTensorBuffer) LiteRtUnlockTensorBuffer;
    explicit Runtime(const std::string& libraries)
        : library(dlopen((libraries + "/libLiteRt.so").c_str(), RTLD_NOW | RTLD_LOCAL)) {
        if (!library) throw std::runtime_error(std::string("Load LiteRT: ") + dlerror());
        try {
            bind(LiteRtCompiledModelIsNonCpuFullyAccelerated, "LiteRtCompiledModelIsNonCpuFullyAccelerated");
            bind(LiteRtCreateCompiledModel, "LiteRtCreateCompiledModel");
            bind(LiteRtCreateEnvironment, "LiteRtCreateEnvironment");
            bind(LiteRtCreateManagedTensorBufferFromRequirements, "LiteRtCreateManagedTensorBufferFromRequirements");
            bind(LiteRtCreateModelFromFd, "LiteRtCreateModelFromFd");
            bind(LiteRtCreateOptions, "LiteRtCreateOptions");
            bind(LiteRtDestroyCompiledModel, "LiteRtDestroyCompiledModel");
            bind(LiteRtDestroyEnvironment, "LiteRtDestroyEnvironment");
            bind(LiteRtDestroyModel, "LiteRtDestroyModel");
            bind(LiteRtDestroyOptions, "LiteRtDestroyOptions");
            bind(LiteRtDestroyTensorBuffer, "LiteRtDestroyTensorBuffer");
            bind(LiteRtGetCompiledModelInputBufferRequirements, "LiteRtGetCompiledModelInputBufferRequirements");
            bind(LiteRtGetCompiledModelOutputBufferRequirements, "LiteRtGetCompiledModelOutputBufferRequirements");
            bind(LiteRtGetMainModelSubgraphIndex, "LiteRtGetMainModelSubgraphIndex");
            bind(LiteRtGetModelSubgraph, "LiteRtGetModelSubgraph");
            bind(LiteRtGetNumSubgraphInputs, "LiteRtGetNumSubgraphInputs");
            bind(LiteRtGetNumSubgraphOutputs, "LiteRtGetNumSubgraphOutputs");
            bind(LiteRtGetRankedTensorType, "LiteRtGetRankedTensorType");
            bind(LiteRtGetSubgraphInput, "LiteRtGetSubgraphInput");
            bind(LiteRtGetSubgraphOutput, "LiteRtGetSubgraphOutput");
            bind(LiteRtGetTensorBufferPackedSize, "LiteRtGetTensorBufferPackedSize");
            bind(LiteRtLockTensorBuffer, "LiteRtLockTensorBuffer");
            bind(LiteRtRunCompiledModel, "LiteRtRunCompiledModel");
            bind(LiteRtSetOptionsHardwareAccelerators, "LiteRtSetOptionsHardwareAccelerators");
            bind(LiteRtUnlockTensorBuffer, "LiteRtUnlockTensorBuffer");
        } catch (...) {
            dlclose(library);
            throw;
        }
    }

    template<class Function>
    void bind(Function& function, const char* name) {
        function = reinterpret_cast<Function>(dlsym(library, name));
        if (!function) throw std::runtime_error(std::string("Missing LiteRT symbol ") + name);
    }
};


void check(LiteRtStatus status, const char* operation) {
    if (status != kLiteRtStatusOk)
        throw std::runtime_error(std::string(operation) + " (LiteRT " + std::to_string(status) + ")");
}

struct Shape {
    int side, channels;
    size_t bytes() const { return size_t(side)*side*channels*4; }
};
using Layout = std::array<Shape,3>;
class Model {
    Layout layout;
    Runtime api;
public:
    explicit Model(const std::string& libraries) : api(libraries) {}
    void open(int fd, size_t offset, size_t length, const std::string& libraries, bool npu,
              const char* cacheDir, const Layout& expected, bool prior) {
        layout = expected;
        const auto hardware = npu ? kLiteRtHwAcceleratorNpu : kLiteRtHwAcceleratorGpu;
        LiteRtAny path{};
        path.type = kLiteRtAnyTypeString;
        path.str_value = libraries.c_str();
        LiteRtAny mask{};
        mask.type = kLiteRtAnyTypeInt;
        mask.int_value = hardware;
        LiteRtAny cache{}, count{}, limit{};
        cache.type = kLiteRtAnyTypeString;
        cache.str_value = cacheDir;
        count.type = limit.type = kLiteRtAnyTypeInt;
        count.int_value = 1;
        limit.int_value = 96 * 1024 * 1024;
        const LiteRtEnvOption config[] = {
            {kLiteRtEnvOptionTagCompilerPluginLibraryDir, path},
            {kLiteRtEnvOptionTagDispatchLibraryDir, path},
            {kLiteRtEnvOptionTagRuntimeLibraryDir, path},
            {kLiteRtEnvOptionTagAutoRegisterAccelerators, mask},
            {kLiteRtEnvOptionTagCompilerCacheDir, cache},
            {kLiteRtEnvOptionTagCompilerCacheMaxConfigsPerModel, count},
            {kLiteRtEnvOptionTagCompilerCacheMaxTotalSize, limit},
        };
        check(api.LiteRtCreateEnvironment(npu && *cacheDir ? 7 : 4, config, &environment), "Create accelerator environment");
        check(api.LiteRtCreateModelFromFd(environment, fd, offset, length, &model), "Load model");
        LiteRtOptions options = nullptr;
        check(api.LiteRtCreateOptions(&options), "Create compilation options");
        std::unique_ptr<LiteRtOptionsT, decltype(api.LiteRtDestroyOptions)> owned(options, api.LiteRtDestroyOptions);
        check(api.LiteRtSetOptionsHardwareAccelerators(options, hardware), "Select accelerator");
        check(api.LiteRtCreateCompiledModel(environment, model, options, &compiled), "Compile model");
        bool accelerated = false;
        check(api.LiteRtCompiledModelIsNonCpuFullyAccelerated(compiled, &accelerated), "Inspect model placement");
        if (!accelerated) throw std::runtime_error("LiteRT could not place the full model on this accelerator");

        LiteRtParamIndex main = 0;
        LiteRtSubgraph graph = nullptr;
        check(api.LiteRtGetMainModelSubgraphIndex(model, &main), "Read primary subgraph index");
        check(api.LiteRtGetModelSubgraph(model, main, &graph), "Read primary subgraph");
        check(api.LiteRtGetNumSubgraphInputs(graph, &inputCount), "Read input count");
        check(api.LiteRtGetNumSubgraphOutputs(graph, &outputCount), "Read output count");
        if (inputCount != (prior ? 2 : 1) || outputCount != (prior ? 1 : 2))
            throw std::runtime_error("Unexpected N7 tensor count");
        for (LiteRtParamIndex i = 0; i < inputCount; ++i) createBuffer(graph, i, true, inputs[i]);
        for (LiteRtParamIndex i = 0; i < outputCount; ++i) createBuffer(graph, i, false, outputs[i]);
    }

    ~Model() {
        for (auto buffer : outputs) if (buffer) api.LiteRtDestroyTensorBuffer(buffer);
        for (auto buffer : inputs) if (buffer) api.LiteRtDestroyTensorBuffer(buffer);
        if (compiled) api.LiteRtDestroyCompiledModel(compiled);
        if (model) api.LiteRtDestroyModel(model);
        if (environment) api.LiteRtDestroyEnvironment(environment);
    }

    void run(uint8_t* data) {
        for (LiteRtParamIndex i = 0; i < inputCount; ++i) transfer(data, layout[i].bytes(), inputs[i], true);
        check(api.LiteRtRunCompiledModel(compiled, 0, inputCount, inputs.data(), outputCount, outputs.data()),
              "Run accelerator");
        for (LiteRtParamIndex i = 0; i < outputCount; ++i)
            transfer(data, layout[inputCount+i].bytes(), outputs[i], false);
    }

private:
    LiteRtEnvironment environment = nullptr;
    LiteRtModel model = nullptr;
    LiteRtCompiledModel compiled = nullptr;
    std::array<LiteRtTensorBuffer, 2> inputs{}, outputs{};
    LiteRtParamIndex inputCount = 0, outputCount = 0;

    void createBuffer(LiteRtSubgraph graph, LiteRtParamIndex index, bool input, LiteRtTensorBuffer& buffer) {
        LiteRtTensor tensor = nullptr;
        LiteRtRankedTensorType type{};
        LiteRtTensorBufferRequirements requirements = nullptr;
        check(input ? api.LiteRtGetSubgraphInput(graph, index, &tensor) : api.LiteRtGetSubgraphOutput(graph, index, &tensor),
              "Read tensor");
        check(api.LiteRtGetRankedTensorType(tensor, &type), "Read tensor layout");
        if (type.element_type != kLiteRtElementTypeFloat32) throw std::runtime_error("Unexpected N7 tensor type");
        auto shape = layout[input ? index : inputCount+index];
        auto& t = type.layout;
        if (t.rank != 4 || t.dimensions[0] != 1 || t.dimensions[1] != shape.side ||
            t.dimensions[2] != shape.side || t.dimensions[3] != shape.channels)
            throw std::runtime_error("Unexpected N7 dimensions");
        check(input ? api.LiteRtGetCompiledModelInputBufferRequirements(compiled, 0, index, &requirements)
                    : api.LiteRtGetCompiledModelOutputBufferRequirements(compiled, 0, index, &requirements),
              "Get accelerator buffer requirements");
        check(api.LiteRtCreateManagedTensorBufferFromRequirements(environment, &type, requirements, &buffer),
              "Allocate accelerator tensor");
    }

    void transfer(uint8_t*& direct, size_t capacity, LiteRtTensorBuffer tensor, bool input) {
        size_t bytes = 0;
        check(api.LiteRtGetTensorBufferPackedSize(tensor, &bytes), "Read tensor byte count");
        if (bytes != capacity)
            throw std::runtime_error("LiteRT tensor size does not match the N7 buffer");
        void* host = nullptr;
        check(api.LiteRtLockTensorBuffer(tensor, &host, input ? kLiteRtTensorBufferLockModeWrite
                                                         : kLiteRtTensorBufferLockModeRead), "Map accelerator tensor");
        if (input) std::memcpy(host, direct, bytes);
        else std::memcpy(direct, host, bytes);
        check(api.LiteRtUnlockTensorBuffer(tensor), "Unmap accelerator tensor");
        if (!input) {
            const float* p = reinterpret_cast<const float*>(direct);
            unsigned bad = 0;
            for (size_t i=0; i<bytes/4; ++i) bad |= !std::isfinite(p[i]);
            if (bad) throw std::runtime_error("Nonfinite N7 output");
        }
        direct += bytes;
    }
};
}

namespace {
int protocol;
void status(char c) { if (write(protocol, &c, 1) != 1) _exit(1); }

uint8_t* connectParent(const char* name, size_t total) {
    sockaddr_un addr{};
    addr.sun_family = AF_UNIX;
    size_t n = strlen(name);
    if (n+1 > sizeof(addr.sun_path)) throw std::runtime_error("Invalid socket name");
    memcpy(addr.sun_path+1, name, n);
    int server = socket(AF_UNIX, SOCK_STREAM|SOCK_CLOEXEC, 0);
    if (server < 0 || bind(server, (sockaddr*)&addr, offsetof(sockaddr_un,sun_path)+n+1) || listen(server, 1))
        throw std::runtime_error("Cannot create shared memory channel");
    status('S');
    int peer = accept4(server, nullptr, nullptr, SOCK_CLOEXEC);
    close(server);
    ucred cred{};
    socklen_t size = sizeof(cred);
    if (peer < 0 || getsockopt(peer,SOL_SOCKET,SO_PEERCRED,&cred,&size) ||
            cred.uid != getuid() || cred.pid != getppid())
        throw std::runtime_error("Invalid parent");
    char tag;
    iovec io{&tag, 1};
    alignas(cmsghdr) char control[CMSG_SPACE(sizeof(int))]{};
    msghdr msg{};
    msg.msg_iov=&io;
    msg.msg_iovlen=1;
    msg.msg_control=control;
    msg.msg_controllen=sizeof(control);
    if (recvmsg(peer,&msg,MSG_CMSG_CLOEXEC)!=1 || tag!=1 || (msg.msg_flags & MSG_CTRUNC))
        throw std::runtime_error("Missing tensor descriptor");
    close(peer);
    auto* h=CMSG_FIRSTHDR(&msg);
    if (!h || h->cmsg_level!=SOL_SOCKET || h->cmsg_type!=SCM_RIGHTS || h->cmsg_len!=CMSG_LEN(sizeof(int)))
        throw std::runtime_error("Invalid tensor descriptor");
    int fd=-1;
    memcpy(&fd,CMSG_DATA(h),sizeof(fd));
    if (ASharedMemory_getSize(fd)!=total) throw std::runtime_error("Invalid tensor size");
    void* data=mmap(nullptr,total,PROT_READ|PROT_WRITE,MAP_SHARED,fd,0);
    close(fd);
    if (data==MAP_FAILED) throw std::runtime_error("Cannot map tensors");
    return static_cast<uint8_t*>(data);
}
}

int main(int argc, char** argv) {
    if (argc!=9 || prctl(PR_SET_PDEATHSIG,SIGKILL) || getppid()==1) return 1;
    protocol=fcntl(1,F_DUPFD_CLOEXEC,3);
    if (protocol<0 || dup2(2,1)<0) return 1;
    try {
        bool prior = !strcmp(argv[5],"prior");
        bool npu = !strcmp(argv[6],"npu");
        Layout shapes=prior ? Layout{{{1280,18},{320,24},{1280,3}}} : Layout{{{328,17},{328,1},{328,2}}};
        size_t total=0;
        for (auto& shape:shapes) total+=shape.bytes();
        auto* data=connectParent(argv[8], total);
        int fd=open(argv[2],O_RDONLY|O_CLOEXEC);
        struct stat st{};
        auto offset=std::stoull(argv[3]), length=std::stoull(argv[4]);
        if (fd<0 || fstat(fd,&st) || offset>=st.st_size || !length || length>st.st_size-offset)
            throw std::runtime_error("Invalid model slice");
        std::string libs(argv[1]);
        Model model(libs);
        model.open(fd,offset,length,libs,npu,argv[7],shapes,prior);
        status('R');
        char operation;
        while (read(0,&operation,1)==1 && operation=='I') {
            model.run(data);
            status('D');
        }
        munmap(data,total);
        return 0;
    } catch(const std::exception& e) {
        __android_log_print(ANDROID_LOG_WARN,"JCamN7","Worker %s %s: %s",argv[5],argv[6],e.what());
        status('E');
        size_t n=std::min<size_t>(strlen(e.what()),240);
        status(static_cast<char>(n));
        if(write(protocol,e.what(),n)!=ssize_t(n)) return 1;
        return 2;
    }
}
