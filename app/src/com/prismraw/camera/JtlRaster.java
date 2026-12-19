package com.prismraw.camera;

import android.graphics.Bitmap;
import android.graphics.ColorSpace;
import android.graphics.ImageDecoder;
import java.io.BufferedInputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.Locale;

/** Detect by bytes, since providers may offer an incorrect MIME type or no name. */
final class JtlRaster {
    static boolean accepts(String type, String displayName) {
        String mime = type == null ? "" : type.toLowerCase(Locale.ROOT);
        String name = displayName == null ? "" : displayName.toLowerCase(Locale.ROOT);
        for (String ext : new String[]{"jpeg","jpg","png","webp","heic","heif","avif"}) {
            if (mime.equals("image/" + ext) || name.endsWith("." + ext)) return true;
        }
        return false;
    }

    static String inputName(BufferedInputStream stream) throws IOException {
        stream.mark(12);
        try {
            byte[] b = new byte[12];
            int n = 0;
            while (n < b.length) {
                int count = stream.read(b, n, b.length - n);
                if (count < 1) break;
                n += count;
            }
            if (n >= 3 && b[0] == -1 && b[1] == -40 && b[2] == -1) return "input.jpg";
            if (n >= 8 && b[0] == -119 && b[1] == 'P' && b[2] == 'N' && b[3] == 'G'
                    && b[4] == 13 && b[5] == 10 && b[6] == 26 && b[7] == 10) return "input.png";
            if (n == 12 && b[4]=='f' && b[5]=='t' && b[6]=='y' && b[7]=='p') {
                String brand = new String(b, 8, 4, StandardCharsets.US_ASCII);
                switch (brand) {
                    case "avif": case "avis": return "input.avif";
                    case "heic": case "heix": case "hevc": case "hevx": case "mif1":
                    case "msf1": case "heim": case "heis": return "input.heic";
                    default: break; // CR3 also has an ftyp box.
                }
            }
            if (n == 12 && b[0] == 'R' && b[1] == 'I' && b[2] == 'F' && b[3] == 'F'
                    && b[8] == 'W' && b[9] == 'E' && b[10] == 'B' && b[11] == 'P') {
                return "input.webp";
            }
            return "input.dng";
        } finally {
            stream.reset();
        }
    }

    static File prepare(File input) throws IOException {
        if (input.length() == 0) throw new IOException("原片为空，请先下载原图");
        String name = input.getName();
        if (name.equals("input.png") || name.equals("input.jpg") || name.equals("input.dng")) return input;
        File target = new File(input.getParentFile(), "input.png");
        Bitmap image;
        try {
            image = ImageDecoder.decodeBitmap(ImageDecoder.createSource(input),
            (decoder, info, source) -> {
                decoder.setAllocator(ImageDecoder.ALLOCATOR_SOFTWARE);
                decoder.setTargetColorSpace(ColorSpace.get(ColorSpace.Named.SRGB));
            });
        } catch (IOException | IllegalArgumentException e) {
            throw new IOException("系统无法解码 " + name.substring(6).toUpperCase(Locale.ROOT) + "，请检查原片或转为 PNG",e);
        } catch (OutOfMemoryError e) {
            throw new IOException("原片解码内存不足，请关闭其他应用后重试",e);
        }
        try (FileOutputStream out = new FileOutputStream(target)) {
            if (!image.compress(Bitmap.CompressFormat.PNG, 100, out))
                throw new IOException("无法写入解码结果，请检查存储空间");
        } finally {
            image.recycle();
        }
        return target;
    }
}
