import std;
import math;
import science_wavelet from "..";

fn main() {
    let x = [1.0, 3.0, 5.0, 7.0];
    let fwd = science_wavelet::transform_wave(x[..], false);
    assert(fwd.ok && abs(fwd.energy_in - fwd.energy_out) < 1.0e-11);
    let rec = science_wavelet::transform_wave(fwd.coeffs[0..4], true);
    assert(rec.ok && abs(rec.coeffs[0] - 1.0) < 1.0e-12 && abs(rec.coeffs[3] - 7.0) < 1.0e-12);

    let bad_x = [1.0, 2.0, 3.0];
    let bad = science_wavelet::transform_wave(bad_x[..], false);
    assert(!bad.ok && bad.rc == 1);
    assert(science_wavelet::wavelet_diagnostic(bad.rc) == "signal length must be power of two in 2..16");
    print("E2E OK");
}
