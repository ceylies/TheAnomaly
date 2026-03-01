draw_set_font(fnt_pixel);
draw_set_halign(fa_left);

// Sample counter
draw_set_color(make_color_rgb(0,255,200));
draw_text(16, 16, "OBJECTIVE: FIND THE SATELLITE");

// Interact prompt
if (obj_drone_1.near_obj != noone && !instance_exists(obj_popup)) {
    draw_set_color(make_color_rgb(255,220,68));
    draw_set_halign(fa_center);
    draw_text(400, 440, "[ E ]  ANALYSE SAMPLE");
}

draw_set_halign(fa_left);

if corruption_strength > 0 {
    repeat(3) {
        var slice_y = irandom(camera_get_view_height(view_camera[0]));
        var slice_h = irandom_range(2, 6);
        var offset  = irandom_range(-12, 12) * corruption_strength;

        gpu_set_blendmode_ext(bm_src_alpha, bm_inv_src_alpha);
        draw_surface_part(application_surface, 0, slice_y, camera_get_view_width(view_camera[0]), slice_h, offset, slice_y);
        gpu_set_blendmode(bm_normal);
    }

    // RGB split
    draw_set_alpha(0.25 * corruption_strength);
    draw_set_color(c_green);
    draw_surface_ext(application_surface, irandom_range(-4,4), 0, 3, 3, 0, c_purple, 0.15 * corruption_strength);
    draw_set_alpha(1);
}