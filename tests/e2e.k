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
    print("E2E OK");
}
