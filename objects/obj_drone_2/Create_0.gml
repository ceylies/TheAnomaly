spd       = 3;
move_speed = 2;
vx        = 0;
vy        = 0;
facing    = 0;   // angle in degrees, 0 = right
samples   = 0;   // collected so far
near_obj  = noone;
corruption_timer = 0;
corruption_strength = 0;
light_radius = 80;

// Camera surface — only shows 800x500 of the big room
camera = camera_create_view(0, 0, 800, 500, 0, id, -1, -1, -1, -1);
darkness = surface_create(camera_get_view_width(view_camera[0]), camera_get_view_height(view_camera[0]));
view_enabled    = true;
view_visible[0] = true;
camera_set_view_size(view_camera[0], 800, 500);