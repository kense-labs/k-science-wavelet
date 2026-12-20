import std;
import math;
import science_wavelet from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ns = [1, 2, 3, 4, 8, 16];
    for ni in 0..6 {
        let n = ns[ni];
        var sig: f64[>..] = [];
        for i in 0..n { sig.push((i + 1) * 1.0); }
        for inv_i in 0..2 {
            let res = science_wavelet::transform_wave(sig[..], inv_i == 1);
            let exp = (n == 2 || n == 4 || n == 8 || n == 16);
            let post = if exp {
                res.rc == 0 && res.len == n && abs(res.energy_in - res.energy_out) < 1.0e-9
            } else {
                res.rc == 1
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
