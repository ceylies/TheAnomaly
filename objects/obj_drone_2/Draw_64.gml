if !surface_exists(darkness) {
    darkness = surface_create(camera_get_view_width(view_camera[0]), camera_get_view_height(view_camera[0]));
}

var cam_px = (x - camera_get_view_x(view_camera[0]));
var cam_py = (y - camera_get_view_y(view_camera[0]));


surface_set_target(darkness);
    draw_clear_alpha(c_black, 1);
    gpu_set_blendmode_ext(bm_zero, bm_zero);
        var current_radius = light_radius * (1 - depth_progress * 0.5);
        draw_circle_color(cam_px, cam_py, current_radius, c_white, c_black, false);
    gpu_set_blendmode(bm_normal);
surface_reset_target();

gpu_set_blendmode_ext(bm_src_alpha, bm_inv_src_alpha);
draw_surface(darkness, 0, 0);
gpu_set_blendmode(bm_normal);

if depth_progress > 0.1 {
    var intensity = (depth_progress - 0.1) / 0.9;

    repeat(floor(intensity * 5)) {
        var slice_y = irandom(camera_get_view_height(view_camera[0]));
        var slice_h = irandom_range(1, 4);
        var offset  = irandom_range(-10, 10) * intensity;

        gpu_set_blendmode_ext(bm_src_alpha, bm_inv_src_alpha);
        draw_surface_part(application_surface, 0, slice_y,
            camera_get_view_width(view_camera[0]), slice_h, offset, slice_y);
        gpu_set_blendmode(bm_normal);
    }

    draw_set_alpha(intensity * 0.3);
    draw_set_color(make_color_rgb(60, 0, 100));
    draw_rectangle(0, 0, camera_get_view_width(view_camera[0]),
        camera_get_view_height(view_camera[0]), false);
    draw_set_alpha(1);
}

draw_set_color(make_color_rgb(0,255,200));
draw_text(16, 16, "OBJECTIVE: INVESTIGATE BELOW");