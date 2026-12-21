namespace visual_bar;

import std;
import .internal.visual_bar_core;

struct BarLayout {
    ok:      bool = false,
    rc:      i64  = 0,
    group_w: i64  = 0,
    bar_w:   i64  = 0,
}

inline fn bar_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_bar_chart_spec"; }
    if rc == 2 { return "chart_too_narrow_for_bars"; }
    return "unknown_error";
}

inline fn group_bars(chart_w: i64, groups: i64, series: i64, group_gap: i64, bar_gap: i64) -> BarLayout {
    if chart_w <= 0 || groups <= 0 || series <= 0 || group_gap < 0 || bar_gap < 0 {
        return BarLayout { ok: false, rc: 1, .. };
    }
    let gw = visual_bar_core::group_width(chart_w, groups, group_gap);
    if gw <= 0 {
        return BarLayout { ok: false, rc: 2, .. };
    }
    let bar_w = (gw - (series - 1) * bar_gap) / series;
    if bar_w <= 0 {
        return BarLayout { ok: false, rc: 2, .. };
    }
    return BarLayout { ok: true, rc: 0, group_w: gw, bar_w: bar_w };
}
