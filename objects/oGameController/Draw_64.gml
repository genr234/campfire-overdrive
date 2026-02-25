var progress = clamp(global.game_time / global.win_time, 0, 1);

var bar_width = 400;
var bar_height = 18;

var x_pos = (display_get_gui_width() - bar_width) / 2;
var y_pos = 20;


draw_set_color(c_dkgray);
draw_rectangle(x_pos, y_pos, x_pos + bar_width, y_pos + bar_height, false);

draw_set_color(make_color_rgb(120, 200, 120));
draw_rectangle(x_pos, y_pos, x_pos + (bar_width * progress), y_pos + bar_height, false);
