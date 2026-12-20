import std;
import visual_bar from "..";

fn main() {
    let r = visual_bar::group_bars(220, 4, 2, 12, 4);
    assert(r.ok && r.group_w == 46 && r.bar_w == 21);

    let narrow = visual_bar::group_bars(20, 4, 3, 4, 4);
    assert(!narrow.ok && narrow.rc == 2);
    assert(visual_bar::bar_diagnostic(narrow.rc) == "chart_too_narrow_for_bars");

    let one = visual_bar::group_bars(100, 1, 1, 0, 0);
    assert(one.ok && one.bar_w == 100);
    assert(visual_bar::bar_diagnostic(0) == "ok");
    assert(visual_bar::bar_diagnostic(1) == "invalid_bar_chart_spec");
    assert(visual_bar::bar_diagnostic(2) == "chart_too_narrow_for_bars");
    assert(visual_bar::bar_diagnostic(99) == "unknown_error");
    let cov_r_1 = visual_bar::group_bars(0, 4, 2, 12, 4);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    let cov_gw = visual_bar::group_bars(10, 4, 1, 10, 0);
    assert(!cov_gw.ok && cov_gw.rc == 2);
    print("E2E OK");
}
