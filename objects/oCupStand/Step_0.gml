// ✅ DRAGGING SYSTEM

// START DRAGGING
if (global.drag_enabled) {
    if (mouse_check_button_pressed(mb_left)) {
        if (position_meeting(mouse_x, mouse_y, id)) {
            if (!global.dragging) {
                if (clone_on_drag) {
                    // 🔁 Create oCup instead of a clone of self
                    var clone = instance_create_layer(x, y, layer, oCup);

                    // Copy important data to the clone
                    clone.image_index = image_index;
                    clone.start_x = x;
                    clone.start_y = y;
                    clone.is_clone = true;
                    clone.clone_on_drag = clone_on_drag; // carry over flag
                    clone.drag_offset_x = mouse_x - x;
                    clone.drag_offset_y = mouse_y - y;

                    // Begin dragging the clone
                    global.dragging = clone;
                } else {
                    // ☕ Don't clone — drag this original object
                    drag_offset_x = mouse_x - x;
                    drag_offset_y = mouse_y - y;

                    global.dragging = id;
                }
            }
        }
    }
}

// DRAGGING IN PROGRESS
if (mouse_check_button(mb_left)) {
    if (global.dragging == id || global.dragging == self) {
        x = mouse_x - drag_offset_x;
        y = mouse_y - drag_offset_y;
    }
}

// STOP DRAGGING (always runs)
if (!mouse_check_button(mb_left)) {
    if (global.dragging == id || global.dragging == self) {

        if (is_clone) {
            // 🗑️ Destroy clone when dropped
            instance_destroy();
        } else {
            // 🔁 Reset original to spawn position
            if (!clone_on_drag) {
                x = start_x;
                y = start_y;
            }
        }

        global.dragging = noone;
    }
}
