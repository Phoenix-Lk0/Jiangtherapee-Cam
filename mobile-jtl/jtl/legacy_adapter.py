"""Run the pre-acceleration vivid renderer through the current worker protocol."""
from dataclasses import replace

import auto_exposure
import darkroom
import engine
import legacy_engine
import pipeline


class Engine(legacy_engine.Engine):
    def analyze_preview(self, photo, grade, options=None, *, inspect=False):
        scan = super().analyze_preview(photo, grade, options)
        fields = scan[4]
        # The old graph applies the edits before inference and returns a
        # single ungrained image, with the inspection maps in the same pass.
        fields.update(_has_signals=True, clean=scan[1], auto_codes=fields['proxy_codes'])
        return scan

    def auto_exposure(self, photo, options):
        # Used only if no meter result was delivered before the process died.
        # Measure the old model's actual output, never initialize a new renderer.
        original = pipeline.develop(photo.proxy[photo.crop], pipeline.Basic(0, 0, 0),
                                    photo.scene_referred)
        target = auto_exposure.luma(engine.codes16(original))

        def measure(ev):
            grade = replace(darkroom.DEFAULT, ev=ev)
            scan = super(Engine, self).analyze_preview(photo, grade, options)
            return auto_exposure.luma(scan[4]['proxy_codes'])

        ev, points = auto_exposure.solve(measure, target, budget=1 if target < .05 else 7)
        return auto_exposure.Match(ev, target, target + points[0], target + points[ev], len(points))
