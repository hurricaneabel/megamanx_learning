draw_self();

draw_set_color(c_red);

draw_rectangle(
    x + bbox_left,
    y + bbox_top,
    x + bbox_right,
    y + bbox_bottom,
    false
);