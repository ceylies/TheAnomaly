// ── Movement ──
var mx = 0, my = 0;
if (keyboard_check(ord("A")) || keyboard_check(vk_left))  mx -= move_speed;
if (keyboard_check(ord("D")) || keyboard_check(vk_right)) mx += move_speed;
if (keyboard_check(ord("W")) || keyboard_check(vk_up))    my -= move_speed;
if (keyboard_check(ord("S")) || keyboard_check(vk_down))  my += move_speed;

// Diagonal normalise so it isn't faster
if (mx != 0 && my != 0) {
    mx *= 0.707;
    my *= 0.707;
}

vx = lerp(vx, mx * spd, 0.2);
vy = lerp(vy, my * spd, 0.2);
x  = clamp(x + vx, 0, room_width);
y  = clamp(y + vy, 0, room_height);

// ── Facing angle ──
if (mx != 0 || my != 0) {
    facing = point_direction(0, 0, mx, my);
}

// ── Interaction ──
near_obj = noone;
var _objs = [obj_coral, obj_corrupt_coral];
for (var i = 0; i < array_length(_objs); i++) {
    var _nearest = instance_nearest(x, y, _objs[i]);
    if (_nearest != noone && distance_to_object(_nearest) < 60) {
        near_obj = _nearest;
    }
}

if (keyboard_check_pressed(ord("E")) && near_obj != noone) {
    if (!instance_exists(obj_popup)) {
        near_obj.collected = true;
        samples++;
        instance_create_layer(0, 0, "Instances", obj_popup);
        obj_popup.title   = near_obj.popup_title;
        obj_popup.message = near_obj.popup_msg;
        with (near_obj) instance_destroy();
    }
}

// ── Camera follow ──
camera_set_view_pos(view_camera[0],
    clamp(x - 400, 0, room_width  - 800),
    clamp(y - 250, 0, room_height - 500));

// ── Win condition ──
if (samples >= 3 && !instance_exists(obj_popup)) {
    room_goto(room_final); // swap for room_level2 later
}

if corruption_timer > 0 {
    corruption_timer--;
    corruption_strength = corruption_timer / 120; // fades out over time
	move_speed = 1;
} else {
    corruption_strength = 0;
	move_speed = 2;
}

depth_progress = y / room_height; // 0 at top, 1 at bottom

// movement instability increases with depth
var wobble = 0;
if depth_progress > 0.2 {
    wobble = sin(current_time * 0.01) * (depth_progress * 4);
}
x += wobble;

// slow movement slightly as you descend
var depth_penalty = 1 - (depth_progress * 0.4);
move_speed = 4 * depth_penalty;