// ── Typewriter ──
if (typing) {
    type_timer++;
    if (type_timer mod 2 == 0) {
        char_index++;
        current_text = string_copy(dialogue[line_index].text, 1, char_index);
        if (char_index >= string_length(dialogue[line_index].text)) {
            typing = false;
        }
    }
}

// ── Advance on click or space ──
if (mouse_check_button_pressed(mb_left) || keyboard_check_pressed(vk_space)) {
    if (typing) {
        current_text = dialogue[line_index].text;
        char_index   = string_length(current_text);
        typing       = false;
    } else {
        line_index++;
        if (line_index >= array_length(dialogue)) {
           room_goto(room_level1); // swap this for your next room when ready
        } else {
            char_index   = 0;
            current_text = "";
            type_timer   = 0;
            typing       = true;
        }
    }
}