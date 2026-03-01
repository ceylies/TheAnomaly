// ── BACKGROUND — draw this first before the drone sprite ──

// Ocean gradient strips
var strip_h = 10;
for (var yy = 0; yy < room_height; yy += strip_h) {
    var t     = yy / room_height;
    var col_r = 0;
    var col_g = floor(lerp(45, 8,  t));
    var col_b = floor(lerp(90, 18, t));
    draw_set_color(make_color_rgb(col_r, col_g, col_b));
    draw_rectangle(0, yy, room_width, yy + strip_h, false);
}

// Caustic light rays from surface
draw_set_alpha(0.05);
draw_set_color(make_color_rgb(80, 200, 255));
for (var i = 0; i < 16; i++) {
    var rx = i * 160 + sin(current_time * 0.0003 + i * 1.3) * 40;
    var rw = 18 + sin(current_time * 0.0005 + i) * 8;
    draw_triangle(rx, 0, rx + rw * 0.5, 0, rx + rw * 3, room_height, false);
}
draw_set_alpha(1);

// Ocean floor
draw_set_color(make_color_rgb(0, 18, 10));
draw_rectangle(0, room_height - 140, room_width, room_height, false);

// Floor rocks
draw_set_color(make_color_rgb(0, 28, 16));
for (var i = 0; i < 22; i++) {
    var rx = i * 112 + 40;
    var rw = 28 + (i mod 5) * 14;
    var rh = 18 + (i mod 4) * 10;
    draw_ellipse(rx, room_height - 140, rx + rw, room_height - 140 + rh, false);
}

// Depth fog bands
for (var yy = 0; yy < room_height; yy += 100) {
    var fog_a = 0.02 + (yy / room_height) * 0.07;
    draw_set_alpha(fog_a);
    draw_set_color(c_black);
    draw_rectangle(0, yy, room_width, yy + 50, false);
}
draw_set_alpha(1);

// Floating particles
draw_set_color(make_color_rgb(100, 180, 210));
draw_set_alpha(0.18);
for (var i = 0; i < 50; i++) {
    var px = (i * 193.7 + current_time * 0.012) mod room_width;
    var py = (i * 97.3  + current_time * 0.006 * (1 + i mod 3)) mod room_height;
    draw_circle(px, py, 1.2, false);
}
draw_set_alpha(1);

// ── DRONE SPRITE — draw after background ──
draw_sprite_ext(spr_drone7, 0, x, y, 4, 4, -facing, c_white, 1);


