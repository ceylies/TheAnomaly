// obj_epicenter Draw Event
draw_self();

// progress bar above satellite
var bar_width = 32;
var progress = charge_timer / charge_required;

// background bar
draw_set_color(c_dkgray);
draw_rectangle(x - bar_width/2, y - 20, x + bar_width/2, y - 14, false);

// fill bar
draw_set_color(c_aqua);
draw_rectangle(x - bar_width/2, y - 20, x - bar_width/2 + (bar_width * progress), y - 14, false);

// border
draw_set_color(c_white);
draw_rectangle(x - bar_width/2, y - 20, x + bar_width/2, y - 14, true);

draw_set_color(c_white);

if revealed {
room_goto(room_ending);
}
