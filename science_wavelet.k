namespace science_wavelet;

import std;
import math;
import .internal.science_wavelet_core;

struct WaveletResult {
    ok:         bool    = false,
    rc:         i64     = 0,
    len:        i64     = 0,
    coeffs:     f64[16] = [0.0; 16],
    energy_in:  f64     = 0.0,
    energy_out: f64     = 0.0,
}

inline fn wavelet_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "signal length must be power of two in 2..16";
}

// inverse == false: forward Haar DWT; inverse == true: inverse Haar DWT
inline fn transform_wave(sig: const f64[:], inverse: bool) -> WaveletResult {
    let n = sig.len;
    if !science_wavelet_core::is_pow2(n) || n > 16 {
        return WaveletResult { ok: false, rc: 1, .. };
    }
    var out = WaveletResult { ok: true, rc: 0, len: n, .. };
    for i in 0..n { out.energy_in += sig[i] * sig[i]; }
    let inv_s2 = 1.0 / sqrt(2.0);
    let half = n / 2;
    if !inverse {
        for i in 0..half {
            let a = sig[2 * i];
            let b = sig[2 * i + 1];
            out.coeffs[i] = (a + b) * inv_s2;
            out.coeffs[half + i] = (a - b) * inv_s2;
        }
    } else {
        for i in 0..half {
            let s = sig[i];
            let d = sig[half + i];
            out.coeffs[2 * i] = (s + d) * inv_s2;
            out.coeffs[2 * i + 1] = (s - d) * inv_s2;
        }
    }
    for i in 0..n { out.energy_out += out.coeffs[i] * out.coeffs[i]; }
    return out;
}
