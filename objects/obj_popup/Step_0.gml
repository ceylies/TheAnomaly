alpha = min(1, alpha + 0.06); // fade in

if (keyboard_check_pressed(ord("E")) || mouse_check_button_pressed(mb_left)) {
    instance_destroy();
}