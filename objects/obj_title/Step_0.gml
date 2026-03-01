// Fade in
if (fade_alpha < 1) {
    fade_alpha = min(1, fade_alpha + 0.01);
}

// Blink the prompt
blink_timer++;
if (blink_timer > 30) {
    show_prompt = !show_prompt;
    blink_timer = 0;
}

// Click or space to go to cutscene
if (fade_alpha >= 1) {
    if (mouse_check_button_pressed(mb_left) || keyboard_check_pressed(vk_space)) {
        room_goto(room_level11);
    }
}