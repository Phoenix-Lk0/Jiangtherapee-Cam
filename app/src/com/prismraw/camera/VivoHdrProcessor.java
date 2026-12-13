package com.prismraw.camera;

import android.content.Context;
import android.hardware.camera2.CameraCharacteristics;
import android.hardware.camera2.CaptureRequest;
import android.hardware.camera2.CaptureResult;
import android.os.SystemClock;
import android.util.Log;
import android.util.Range;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;
import java.util.concurrent.TimeUnit;

/** Native fusion, sensor-profile-preserving Classic DNG and gallery publishing. */
final class VivoHdrProcessor {
    private VivoHdrProcessor() {}

    static RawStore.Saved merge(Context context, VivoHdrBurst batch) throws Exception {
        long prepareStartedAt = SystemClock.elapsedRealtime();
        JSONArray groups = new JSONArray();
        VivoHdrBurst.Inputs inputs = batch.superRaw ? batch.prepareSuperRaw(groups) : batch.prepare();
        long profileStartedAt = SystemClock.elapsedRealtime();
        File job = batch.job;
        File script = new File(job, "runtime");
        JSONObject temporal = null;
        CaptureResult reference = batch.results[inputs.reference];
        Integer referenceIso = reference.get(CaptureResult.SENSOR_SENSITIVITY);
        Range<Integer> isoRange = batch.characteristics.get(CameraCharacteristics.SENSOR_INFO_SENSITIVITY_RANGE);
        float referenceGain = referenceIso != null && referenceIso > 0 && isoRange != null
                && isoRange.getLower() > 0 ? (float) referenceIso / isoRange.getLower() : 1f;
        try (FileOutputStream stream = new FileOutputStream(new File(job, "reference.dng"))) {
            batch.writeDng(inputs.reference, stream);
        }
        long fusionStartedAt = SystemClock.elapsedRealtime();
        VivoAihdr.Result merged = null;
        if (batch.night) VivoNight.merge(context, batch, inputs);
        else {
            if (batch.superRaw) temporal = runTemporal(context, job, inputs, groups);
            merged = VivoAihdr.merge(context, job, inputs.width, inputs.height, inputs.cfa,
                    inputs.files, inputs.counts, inputs.exposures, inputs.exposureSeconds,
                    inputs.shot, inputs.read, inputs.whiteBalance, batch.superRaw, referenceGain);
        }
        long exportStartedAt = SystemClock.elapsedRealtime();
        for (File frame : inputs.files) frame.delete();
        JSONObject spec = new JSONObject().put("width", inputs.width).put("height", inputs.height)
                .put("cfa", inputs.cfa).put("orientation", batch.orientation)
                .put("linearWhite", batch.night ? 1 : merged.linearWhite)
                .put("iso", referenceIso)
                .put("exposureNs", reference.get(CaptureResult.SENSOR_EXPOSURE_TIME));
        if (batch.night || batch.superRaw) spec.put("rawCodeWhite", VivoAihdr.WHITE_LEVEL);
        Float aperture = reference.get(CaptureResult.LENS_APERTURE);
        if (aperture != null) spec.put("aperture", aperture);
        Files.write(new File(job, "job.json").toPath(), spec.toString().getBytes(StandardCharsets.UTF_8));
        Process process = null;
        try {
            File log = new File(job, "export.log");
            process = JsrSfProcessor.engine(context, job, "vivo_hdr_export.py", log).start();
            File request = new File(job, "preview-request.json");
            long deadline = SystemClock.elapsedRealtime() + 180000;
            boolean previewDone = false;
            while (!process.waitFor(50, TimeUnit.MILLISECONDS)) {
                if (!previewDone && request.isFile()) {
                    JsrSfProcessor.renderPreviews(job, request, false, process, deadline);
                    previewDone = true;
                }
                if (SystemClock.elapsedRealtime() >= deadline) throw new IOException("HDR DNG 显影超时");
            }
            if (log.length() > 0 && log.length() < 64 * 1024)
                Log.i("JCamVivoHdr", new String(Files.readAllBytes(log.toPath()), StandardCharsets.UTF_8).trim());
            File dng = new File(job, "merged.dng"), jpg = new File(job, "merged.jpg");
            if (process.exitValue() != 0 || !dng.isFile() || !jpg.isFile())
                throw new IOException("HDR 全分辨率 DNG 导出失败");
            String name = outputName(batch);
            spec.put("capture", batch.night ? "Night Camera2 RAW burst" :
                    batch.superRaw ? "SuperRAW CFA exposure bracket" : "AIHDR exposure bracket")
                    .put("rawUnmodified", false).put("groupCounts", new JSONArray(inputs.capturedCounts))
                    .put("modelGroupCounts", new JSONArray(inputs.counts))
                    .put("modelFrameIndices", new JSONArray(inputs.modelFrameIndices))
                    .put("measuredExposures", new JSONArray(inputs.exposures));
            if (temporal != null) spec.put("temporalNoise", temporal);
            else spec.put("shotNoise", new JSONArray(inputs.shot)).put("readVariance", new JSONArray(inputs.read));
            if (merged != null) spec.put("modelSeconds", merged.modelSeconds).put("fusionSeconds", merged.wallSeconds)
                    .put("tiles", merged.tiles);
            else spec.put("backend", "PD2547MA CPU RAWNR");
            long publishStartedAt = SystemClock.elapsedRealtime();
            RawStore.Saved saved = batch.night
                    ? RawStore.publishFiles(context, new File[]{jpg, dng}, new String[]{name + ".jpg", name + ".dng"}, spec)
                    : RawStore.publishFiles(context, new File[]{dng, jpg}, new String[]{name + ".dng", name + ".jpg"}, spec);
            long publishedAt = SystemClock.elapsedRealtime();
            JSONObject stages = new JSONObject().put("focusMeteringAndScheduleMs", batch.startedAt - batch.shutterAt)
                    .put("captureMs", prepareStartedAt - batch.startedAt)
                    .put("prepareMs", profileStartedAt - prepareStartedAt)
                    .put("referenceDngMs", fusionStartedAt - profileStartedAt)
                    .put("fusionWrapperMs", exportStartedAt - fusionStartedAt);
            if (merged != null) stages.put("assetSeconds", merged.assetSeconds)
                    .put("setupSeconds", merged.setupSeconds).put("rawReadSeconds", merged.rawReadSeconds)
                    .put("registrationSeconds", merged.registrationSeconds).put("referenceRgbSeconds", merged.referenceRgbSeconds)
                    .put("packingSeconds", merged.packingSeconds).put("stitchingSeconds", merged.stitchingSeconds)
                    .put("exposureAlignmentSeconds", merged.exposureAlignmentSeconds)
                    .put("mergeSeconds", merged.mergeSeconds).put("mosaicOutputSeconds", merged.outputSeconds);
            stages.put("exportMs", publishStartedAt - exportStartedAt).put("publishMs", publishedAt - publishStartedAt);
            spec.put("shutterToPublishMs", publishedAt - batch.shutterAt)
                    .put("captureToPublishMs", publishedAt - batch.startedAt)
                    .put("stages", stages)
                    .put("requestedMarkers", new JSONArray(batch.markers))
                    .put("referenceFrame", inputs.reference);
            JSONArray requestedFrames = new JSONArray(), actualFrames = new JSONArray();
            for (int i = 0; i < batch.results.length; i++) {
                CaptureRequest cameraRequest = batch.requests.get(i);
                CaptureResult result = batch.results[i];
                requestedFrames.put(new JSONObject()
                        .put("exposureNs", cameraRequest.get(CaptureRequest.SENSOR_EXPOSURE_TIME))
                        .put("iso", cameraRequest.get(CaptureRequest.SENSOR_SENSITIVITY)));
                actualFrames.put(new JSONObject()
                        .put("timestampNs", batch.timestamps[i])
                        .put("exposureNs", result.get(CaptureResult.SENSOR_EXPOSURE_TIME))
                        .put("iso", result.get(CaptureResult.SENSOR_SENSITIVITY)));
            }
            spec.put("requestedFrames", requestedFrames).put("actualFrames", actualFrames);
            RawStore.audit(context, batch.night ? "vivo-night-last-capture.json" :
                    batch.superRaw ? "vivo-superraw-last-capture.json" : "vivo-hdr-last-capture.json", spec);
            Log.i("JCamVivoHdr", spec.toString());
            return saved;
        } finally {
            if (process != null && process.isAlive()) {
                process.destroyForcibly();
                try { process.waitFor(); }
                catch (InterruptedException interrupted) { Thread.currentThread().interrupt(); }
            }
            JsrSfProcessor.deleteJob(script);
        }
    }

    private static JSONObject runTemporal(Context context, File job, VivoHdrBurst.Inputs inputs,
                                          JSONArray groups) throws Exception {
        JSONObject spec = new JSONObject().put("width", inputs.width).put("height", inputs.height)
                .put("cfa", inputs.cfa).put("groups", groups);
        Files.write(new File(job, "superraw.json").toPath(), spec.toString().getBytes(StandardCharsets.UTF_8));
        File log = new File(job, "temporal.log");
        Process worker = JsrSfProcessor.engine(context, job, "superraw_temporal.py", log).start();
        try {
            if (!worker.waitFor(95, TimeUnit.SECONDS)) throw new IOException("SuperRAW 帧间处理超时");
            if (worker.exitValue() != 0) throw new IOException("SuperRAW 帧间处理失败，退出码 " + worker.exitValue());
            JSONObject report = new JSONObject(new String(Files.readAllBytes(
                    new File(job, "superraw-noise.json").toPath()), StandardCharsets.UTF_8));
            for (File frame : inputs.files) {
                if (frame.length() != 2L * inputs.width * inputs.height)
                    throw new IOException("SuperRAW 曝光档输出不完整");
            }
            JSONArray results = report.getJSONArray("groups");
            for (int i = 0; i < groups.length(); i++) {
                JSONObject group = groups.getJSONObject(i);
                results.getJSONObject(i).put("frameIndices", group.getJSONArray("indices"));
                JSONArray frames = group.getJSONArray("frames");
                for (int f = 0; f < frames.length(); f++) new File(job, frames.getString(f)).delete();
            }
            return report;
        } finally {
            if (worker.isAlive()) worker.destroyForcibly();
            if (log.isFile() && log.length() < 64 * 1024)
                Log.i("JCamVivoHdr", new String(Files.readAllBytes(log.toPath()), StandardCharsets.UTF_8).trim());
        }
    }

    static RawStore.Saved recover(Context context, VivoHdrBurst batch) throws Exception {
        String name = outputName(batch);
        RawStore.Saved last = null;
        for (int i = 0; i < batch.frames.length; i++) {
            if (batch.frames[i] == null || batch.results[i] == null) continue;
            File source = new File(batch.job, "original-" + i + ".dng");
            try {
                try (FileOutputStream stream = new FileOutputStream(source)) { batch.writeDng(i, stream); }
                last = RawStore.publishFiles(context, new File[]{source},
                        new String[]{String.format(Locale.US, "%s_%02d.dng", name, i + 1)},
                        new JSONObject().put("capture", batch.night ? "Night fallback" :
                                batch.superRaw ? "SuperRAW fallback" : "AIHDR fallback").put("rawUnmodified", true)
                                .put("timestampNs", batch.timestamps[i]));
            } finally {
                source.delete();
            }
        }
        return last;
    }

    private static String outputName(VivoHdrBurst batch) {
        String prefix = batch.night ? "JCam_Night_" : batch.superRaw ? "JCam_SuperRAW_" : "JCam_AIHDR_";
        return prefix + new SimpleDateFormat("yyyyMMdd_HHmmss_SSS", Locale.US).format(new Date());
    }
}
