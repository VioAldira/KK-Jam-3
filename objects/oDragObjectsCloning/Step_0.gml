/// ✅ UNIVERSAL DRAGGING SYSTEM

// START DRAGGING
if (global.drag_enabled) {
    if (mouse_check_button_pressed(mb_left)) {
        if (position_meeting(mouse_x, mouse_y, id)) {
            if (!global.dragging) {
                if (clone_on_drag) {
                    // 🔁 Create a clone at mouse position
                    var clone = instance_create_layer(mouse_x, mouse_y, layer, object_index);

                    // Copy properties
                    clone.image_index = image_index;
                    clone.image_xscale = image_xscale;
                    clone.image_yscale = image_yscale;

                    clone.start_x = x;
                    clone.start_y = y;
                    clone.is_clone = true;
                    clone.clone_on_drag = clone_on_drag;

                    // Offset to center on mouse
                    clone.drag_offset_x = sprite_width * image_xscale * 0.5;
                    clone.drag_offset_y = sprite_height * image_yscale * 0.5;

                    global.dragging = clone;
                } else {
                    // ☕ Drag original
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
	show_debug_message("Mencoba drag objek: " + object_get_name(object_index));
    if (global.dragging == id || global.dragging == self) {
        x = mouse_x - drag_offset_x;
        y = mouse_y - drag_offset_y;
    }
}

// END DRAGGING
if (mouse_check_button_released(mb_left)) {
	if (global.dragging != noone) {
		if (instance_exists(global.dragging)) {
            
            var _dragged_inst = global.dragging; // Ambil ID instance yang diseret
            
            var is_on_trash = place_meeting(_dragged_inst.x, _dragged_inst.y, oTrashcan);
            
            // --- BARIS DEBUG ANDA SEKARANG AKAN MUNCUL ---
            show_debug_message("Drop released. On trash? " + string(is_on_trash));

            if (is_on_trash) {
                var can_be_destroyed = true;
                var item_id = variable_instance_get(_dragged_inst, "item_name");
                
                switch (item_id) {
                    case "Milk":
                    case "ArabicaBeans":
                    case "Hazelnut":
                    case "Creamer":
                    case "BlackCoffee":
                    case "CocoaPowder":
                    case "RobustaBeans":
					case "Caramel":
                        can_be_destroyed = false;
                        break;
                }
                
                if (can_be_destroyed) {
                    instance_destroy(_dragged_inst);
                } else {
                    _dragged_inst.x = _dragged_inst.start_x;
                    _dragged_inst.y = _dragged_inst.start_y;
                }

            } else {
                // Perilaku default jika tidak di atas kotak sampah
                var is_a_clone = variable_instance_get(_dragged_inst, "is_clone");
                if (is_a_clone == true) {
                    instance_destroy(_dragged_inst);
                } else {
                    _dragged_inst.x = _dragged_inst.start_x;
                    _dragged_inst.y = _dragged_inst.start_y;
                }
            }
        }
        
        // Selalu reset status drag setelah selesai
        global.dragging = noone;
    }
}