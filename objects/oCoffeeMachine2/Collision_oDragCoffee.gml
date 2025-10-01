if (!other.ingredient) exit;

if (array_length(items) < 1) {
    array_push(items, other.item_name);

    if (other.object_index == oCup) {
        has_cup = true; // ✅ Track cup presence
        // Spawn visual cup clone on the machine
        instance_create_layer(x, y, "Items", oCupClone);
    }

    // Stop dragging if it was being dragged
    if (global.dragging == other.id) {
        global.dragging = noone;
    }

    // Remove dragged cup
    instance_destroy(other);
}
