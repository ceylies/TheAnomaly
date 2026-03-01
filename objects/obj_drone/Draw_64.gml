draw_set_font(fnt_pixel);
draw_set_halign(fa_left);

// Sample counter
draw_set_color(make_color_rgb(0,255,200));
draw_text(16, 16, "SAMPLES: " + string(obj_drone.samples) + " / 3");

// Interact prompt
if (obj_drone.near_obj != noone && !instance_exists(obj_popup)) {
    draw_set_color(make_color_rgb(255,220,68));
    draw_set_halign(fa_center);
    draw_text(400, 440, "[ E ]  ANALYSE SAMPLE");
}

draw_set_halign(fa_left);