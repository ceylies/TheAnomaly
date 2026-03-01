if !surface_exists(darkness) {
    darkness = surface_create(camera_get_view_width(view_camera[0]), camera_get_view_height(view_camera[0]));
}

var px = (obj_drone_1.x - camera_get_view_x(view_camera[0]));
var py = (obj_drone_1.y - camera_get_view_y(view_camera[0]));

surface_set_target(darkness);
    draw_clear_alpha(c_black, 1);

    gpu_set_blendmode_ext(bm_zero, bm_zero);
        draw_circle_color(px, py, light_radius, c_white, c_black, false);
    gpu_set_blendmode(bm_normal);

surface_reset_target();

gpu_set_blendmode_ext(bm_src_alpha, bm_inv_src_alpha);
draw_surface(darkness, 0, 0);
gpu_set_blendmode(bm_normal);