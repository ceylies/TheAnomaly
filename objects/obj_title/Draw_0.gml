// Black background
draw_set_color(c_black);
draw_rectangle(0, 0, 800, 500, false);

draw_set_alpha(fade_alpha);
draw_set_font(fnt_pixel_large);

// "THE ANOMALY" title
draw_set_color(make_color_rgb(0, 255, 200));
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_text(400, 180, "THE ANOMALY");

// Subtitle lines
draw_set_font(fnt_pixel);
draw_set_color(make_color_rgb(255, 68, 68));
draw_text(400, 240, "SOMETHING IS WRONG");
draw_text(400, 268, "WITH THE OCEAN.");
draw_text(400, 310, "AND WE DON'T KNOW WHY.");

// Blinking prompt
if (show_prompt) {
    draw_set_color(make_color_rgb(0, 200, 150));
    draw_text(400, 360, "> CLICK TO BEGIN");
}

draw_set_alpha(1);
draw_set_halign(fa_left);   // always reset
draw_set_valign(fa_top);