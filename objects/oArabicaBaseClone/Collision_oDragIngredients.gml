// Only allow up to 2 items
// Only accept items that are mixable
if (array_length(items) < 2) {
    array_push(items, other.item_name);

    if (global.dragging == other.id) {
        global.dragging = noone;
    }

    instance_destroy(other);
}
