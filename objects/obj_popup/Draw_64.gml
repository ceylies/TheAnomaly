var bx = 160;  // box x
var by = 280;  // box y — sits in lower portion, not full screen
var bw = 480;
var bh = 180;

draw_set_alpha(alpha);

// Box background
draw_set_color(make_color_rgb(0, 8, 18));
draw_rectangle(bx, by, bx+bw, by+bh, false);

// Border
draw_set_color(make_color_rgb(0, 255, 200));
draw_rectangle(bx, by, bx+bw, by+bh, true);
draw_rectangle(bx+2, by+2, bx+bw-2, by+4, false); // inner top accent

// Title
draw_set_font(fnt_pixel);
draw_set_color(make_color_rgb(255, 220, 68));
draw_set_halign(fa_left);
draw_text(bx+16, by+16, title);

// Message body
draw_set_color(make_color_rgb(180, 240, 220));
draw_text_ext(bx+16, by+40, message, 18, bw-32);

// Dismiss hint
draw_set_color(make_color_rgb(0, 160, 120));
draw_set_halign(fa_right);
draw_text(bx+bw-16, by+bh-20, "[ E ] CLOSE");

draw_set_alpha(1);
draw_set_halign(fa_left);