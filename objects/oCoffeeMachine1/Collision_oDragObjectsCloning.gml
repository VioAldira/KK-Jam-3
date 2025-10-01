// Only allow up to 2 items
// Only accept items that are mixable
if (other.item_name == "BlackCoffee") {
    exit; // ignore this item
}

if (other.item_name == "CocainePowder") {
    exit; // ignore this item
}

if (!other.ingredient) exit;

if (array_length(items) < 2) {
    array_push(items, other.item_name);

    if (global.dragging == other.id) {
        global.dragging = noone;
    }

    instance_destroy(other);
}
