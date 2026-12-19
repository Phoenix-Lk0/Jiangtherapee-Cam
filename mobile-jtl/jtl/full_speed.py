import os

class FullSpeed:
    apple=gpu=False
    compute=failure=None
    def __init__(self):
        self.opencl=os.environ.get("JTL_CPU_ONLY")!="1" and (not os.environ.get("JTL_LIB") or bool(os.environ.get("JTL_APK")))
        self.sessions={}
    def available(self,path):
        return False
    def run(self,path,inputs):
        return None
