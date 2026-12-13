#pragma once
#include "lcnn.hpp"
#include "lidn.hpp"
#include "neural_gpu.hpp"
#include <memory>

namespace neural {
class CompactSession {
    bool lidn;
    const bool allowCooperativeMatrix;
    std::unique_ptr<ncnn::Net> net;
    bool vulkan=false,half=false;
    void load(AAssetManager* assets,bool useGpu){
        auto next=std::make_unique<ncnn::Net>();
        bool fp16=useGpu&&ncnn::get_gpu_info().support_fp16_storage()&&ncnn::get_gpu_info().support_fp16_arithmetic();
        next->opt.use_vulkan_compute=useGpu;
        next->opt.use_cooperative_matrix=allowCooperativeMatrix;
        next->opt.use_fp16_packed=next->opt.use_fp16_storage=next->opt.use_fp16_arithmetic=fp16;
        next->opt.num_threads=4;
        if(next->load_param(assets,lidn?"lidn.param":"lcnn.param")||next->load_model(assets,lidn?"lidn.bin":"lcnn.bin"))
            throw std::runtime_error("Could not initialize RAW neural model");
        net=std::move(next);vulkan=useGpu;half=fp16;
    }
    template<class Render>
    std::vector<float> decodeWith(AAssetManager* assets,const std::function<bool(int,int)>& cancel,Render render){
        initGpu();
        if(!net){
            if(ncnn::get_gpu_count()>0){try{load(assets,true);}catch(const std::runtime_error&){}}
            if(!net)load(assets,false);
        }
        if(vulkan){
            try{return render();}
            catch(const std::exception&){if(cancel(0,1))throw;net.reset();load(assets,false);}
        }
        return render();
    }
public:
    explicit CompactSession(bool fastLidn,bool allowCooperativeMatrix=true)
        :lidn(fastLidn),allowCooperativeMatrix(allowCooperativeMatrix){}
    bool matches(bool fastLidn)const{return lidn==fastLidn;}
    const char* backend()const{return vulkan?(half?"ncnn-vulkan-fp16":"ncnn-vulkan-fp32"):"ncnn-cpu-fp32";}
    std::vector<float> decode(AAssetManager* assets,const std::vector<float>& raw,
            int w,int h,int rx,int ry,bool full,const std::function<bool(int,int)>& cancel){
        return decodeWith(assets,cancel,[&]{
            if(lidn)return lidnTiles(*net,raw,w,h,rx,ry,vulkan?512:192,vulkan?384:144,cancel);
            return lcnnTiles(*net,raw,w,h,rx,ry,vulkan?(full?384:256):176,vulkan?(full?256:192):144,cancel);
        });
    }
    std::vector<float> decodeLcnnRegion(AAssetManager* assets,const float* raw,
            int w,int h,int rx,int ry,LcnnRegion region){
        if(lidn)throw std::logic_error("LCNN region requires the LCNN model");
        const auto cancel=[](int,int){return false;};
        return decodeWith(assets,cancel,[&]{
            return lcnnTiles(*net,raw,w,h,rx,ry,vulkan?384:176,vulkan?256:144,region,cancel);
        });
    }
};
}
