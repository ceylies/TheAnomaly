// ── Background ──
draw_sprite_ext(spr_lab_background, 0, 0, 0, 4, 4, 0, c_white, 1);

// ── Characters ──
var spk = dialogue[line_index].char_id;

if (spk == "reyes" || spk== "voss") {
    draw_sprite_ext(spr_reyes, 0, 80, 160, 4, 4, 0, c_white, 1);
	draw_sprite_ext(spr_voss,  0, 320, 160, 4, 4, 0, c_white, 1);
} else if (spk == "voss") {
    draw_sprite_ext(spr_voss,  0, 560, 160, 4, 4, 0, c_white, 1);
} else {
    // Show both for system message
    draw_sprite_ext(spr_reyes, 0, 80, 160, 4, 4, 0, c_white, 1);
	draw_sprite_ext(spr_voss,  0, 320, 160, 4, 4, 0, c_white, 1);
}

// ── Dialogue box background ──
draw_set_alpha(0.93);
draw_set_color(make_color_rgb(0, 5, 14));
draw_rectangle(0, 355, 800, 500, false);
draw_set_alpha(1);

// ── Top border line ──
draw_set_color(make_color_rgb(0, 255, 200));
draw_rectangle(0, 355, 800, 357, false);

// ── Speaker name ──
draw_set_font(fnt_pixel);
var name_col;
if (spk == "voss")       name_col = make_color_rgb(136, 221, 255);
else if (spk == "none")  name_col = make_color_rgb(255, 68,  68);
else                     name_col = make_color_rgb(255, 221, 68);
draw_set_color(name_col);
draw_text(24, 368, dialogue[line_index].speaker);

// ── Dialogue text ──
draw_set_color(make_color_rgb(200, 255, 230));
draw_text_ext(24, 392, current_text, 26, 752);

// ── Blinking advance hint ──
if (!typing) {
    if ((current_time mod 900) < 450) {
        draw_set_color(make_color_rgb(0, 200, 150));
        draw_text(740, 472, "CLICK");
    }
}

draw_set_color(c_white); // always reset colour at end