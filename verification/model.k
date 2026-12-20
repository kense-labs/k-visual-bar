import std;
import visual_bar from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for cw_i in 0..4 {
        for g_i in 0..2 {
            for s_i in 0..3 {
                let cw = if cw_i == 0 { 0 } else if cw_i == 1 { 16 } else if cw_i == 2 { 40 } else { 120 };
                let g = if g_i == 0 { 2 } else { 4 };
                let s = if s_i == 0 { 0 } else if s_i == 1 { 2 } else { 4 };
                let gw = if cw > 0 { (cw - (g - 1) * 4) / g } else { 0 };
                let bw = if s > 0 { (gw - (s - 1) * 2) / s } else { 0 };
                let exp = cw > 0 && s > 0 && gw > 0 && bw > 0;
                let r = visual_bar::group_bars(cw, g, s, 4, 2);
                let post = if exp {
                    r.rc == 0 && r.group_w == gw && r.bar_w == bw && r.bar_w >= 1
                } else {
                    r.rc > 0 && r.bar_w == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
