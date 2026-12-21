namespace visual_bar_core;

inline fn group_width(chart_w: i64, groups: i64, group_gap: i64) -> i64 {
    return (chart_w - (groups - 1) * group_gap) / groups;
}
