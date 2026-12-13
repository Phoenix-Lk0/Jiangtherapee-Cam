"""Pillow on Android ships without its LittleCMS extension."""
import ctypes as ct
import os
from pathlib import Path
from functools import lru_cache

import numpy as np
from PIL import Image


@lru_cache(maxsize=1)
def library():
    cms = ct.CDLL(str(Path(os.environ["JTL_LIB"]) / "libjtlcms.so"))
    cms.cmsOpenProfileFromMem.argtypes = [ct.c_void_p, ct.c_uint32]
    cms.cmsOpenProfileFromMem.restype = ct.c_void_p
    cms.cmsCreate_sRGBProfile.argtypes = []
    cms.cmsCreate_sRGBProfile.restype = ct.c_void_p
    cms.cmsCreateTransform.argtypes = [
        ct.c_void_p, ct.c_uint32, ct.c_void_p, ct.c_uint32, ct.c_uint32, ct.c_uint32
    ]
    cms.cmsCreateTransform.restype = ct.c_void_p
    cms.cmsDoTransform.argtypes = [ct.c_void_p, ct.c_void_p, ct.c_void_p, ct.c_uint32]
    cms.cmsDoTransform.restype = None
    cms.cmsDeleteTransform.argtypes = [ct.c_void_p]
    cms.cmsDeleteTransform.restype = None
    cms.cmsCloseProfile.argtypes = [ct.c_void_p]
    cms.cmsCloseProfile.restype = ct.c_int
    return cms


def pixel_type(color_space, channels):
    # LittleCMS COLORSPACE_SH, CHANNELS_SH, BYTES_SH (8-bit samples).
    return (color_space << 16) | (channels << 3) | 1


def to_srgb(image, profile):
    modes = {"RGB": pixel_type(4, 3), "L": pixel_type(3, 1),
             "CMYK": pixel_type(6, 4)}
    if image.mode not in modes:
        image = image.convert("RGB")
    cms = library()
    data = ct.create_string_buffer(profile)
    source = cms.cmsOpenProfileFromMem(data, len(profile))
    target = cms.cmsCreate_sRGBProfile()
    transform = None
    try:
        if not source or not target:
            raise ValueError("无法识别这张照片的色彩配置。")
        transform = cms.cmsCreateTransform(source, modes[image.mode], target,
                                           modes["RGB"], 0, 0)
        if not transform:
            raise ValueError("无法转换这张照片的色彩配置。")
        pixels = np.ascontiguousarray(image, dtype=np.uint8)
        width, height = image.size
        rgb = np.empty((height, width, 3), dtype=np.uint8)
        cms.cmsDoTransform(transform, pixels.ctypes.data, rgb.ctypes.data, width * height)
        return Image.fromarray(rgb)
    finally:
        if transform:
            cms.cmsDeleteTransform(transform)
        if source:
            cms.cmsCloseProfile(source)
        if target:
            cms.cmsCloseProfile(target)
