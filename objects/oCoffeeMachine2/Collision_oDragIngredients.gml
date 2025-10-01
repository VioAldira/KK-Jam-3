if (!other.ingredient) exit;

// Only allow if there's already a cup in the machine
if (!has_cup) exit;

if (array_length(items) < 2) {
    array_push(items, other.item_name);

    if (global.dragging == other.id) {
        global.dragging = noone;
    }

    instance_destroy(other);

    // ✅ Check immediately after adding ingredient
    if (array_length(items) == 2) {
        var a = items[0];
        var b = items[1];
        var ingredients = [a, b];
        array_sort(ingredients, true);
        var combo = ingredients[0] + "+" + ingredients[1];

        show_debug_message("Combo: " + combo);

        switch (combo) {

			case "ArabicaPowder+EmptyCup":
                show_debug_message("Spawning coffee!");
				audio_play_sound(BlenderSound, 1, false);
                alarm[1] = room_speed * 6;
                break;
			
			
            default:
                show_message("Nothing interesting happens... 😐");
        }
	
	  // Clear items for next mix
    items = [];
    }
}

