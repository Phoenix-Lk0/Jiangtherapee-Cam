"""Resolve the exposure for one JCam worker, including export before first preview."""
from dataclasses import asdict
import sys
import ort_mobile


def pending(values):
    return (values.get('_auto', True) and not values.get('_manual', 'ev' in values)
            and not values.get('_failed', False) and '_base' not in values)


class Meter:
    def __init__(self):
        self.key = self.result = None

    def resolve(self, model, photo, values, serial, send, cancel):
        measure = pending(values)
        enabled = values.pop('_auto', True)
        manual = values.pop('_manual', 'ev' in values)
        base = values.pop('_base', 0)
        failed = values.pop('_failed', False)
        if manual:
            return
        if not measure:
            values['ev'] = base if enabled and not failed else 0
            return
        key = photo.identity, model.profile
        if cancel():
            raise InterruptedError()
        if key != self.key:
            opts = ort_mobile.RunOptions()
            if hasattr(opts, 'check_cancel'):
                opts.check_cancel = cancel
            try:
                match = model.auto_exposure(photo, opts)
            except InterruptedError:
                raise
            except Exception as exc:
                if cancel():
                    raise InterruptedError() from exc
                print('JTL auto exposure:', repr(exc), file=sys.stderr, flush=True)
                values['ev'] = 0
                send('meter', id=serial, ev=0, failed=True)
                return
            self.key, self.result = key, match
        if cancel():
            raise InterruptedError()
        values['ev'] = self.result.ev
        send('meter', id=serial, **asdict(self.result))
