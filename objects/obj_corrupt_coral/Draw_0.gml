var glow = 0.6 + sin(pulse) * 0.4;
draw_sprite_ext(sprite_index, 0, x, y, 4, 4, 0, make_color_rgb(180, 0, 255), glow);