namespace science_wavelet_core;

import std;

inline fn is_pow2(n: i64) -> bool {
    return n >= 2 && (n & (n - 1)) == 0;
}
