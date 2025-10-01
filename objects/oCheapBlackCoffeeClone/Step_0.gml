// ✅ ONLY allow drag if it's enabled
if (global.drag_enabled) {
    
    // START DRAGGING
    if (mouse_check_button_pressed(mb_left)) {
        if (position_meeting(mouse_x, mouse_y, id)) {
            if (!global.dragging || global.dragging == id) {
                global.dragging = id;
                drag_offset_x = mouse_x - x;
                drag_offset_y = mouse_y - y;
            }
        }
    }

    // DRAGGING
    if (mouse_check_button(mb_left)) {
        if (global.dragging == id) {
            x = mouse_x - drag_offset_x;
            y = mouse_y - drag_offset_y;
        }
    }
}

// STOP DRAGGING
if (mouse_check_button_released(mb_left)) {
    if (global.dragging == id) {
        global.dragging = noone;

        // ✅ If dropped in oDropBox1 → snap to it and stay there
        if (position_meeting(x, y, oDropBox1)) {
            var drop = instance_place(x, y, oDropBox1);
            if (drop != noone) {
                x = drop.x;
                y = drop.y;
            }
            // Stays here — do nothing else
        } else {
            // ❌ Outside drop box → go back to start
            x = start_x;
            y = start_y;
        }
    }
}
