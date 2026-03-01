if place_meeting(x, y, obj_drone_1) {
    charge_timer++;
    active = true;
    if charge_timer >= charge_required {
        room_goto(room_final);
    }
} else {
    charge_timer = max(0, charge_timer - 2); // drains if you leave
    active = false;
}