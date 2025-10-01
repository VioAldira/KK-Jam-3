// Only allow up to 2 items
if (array_length(items) >= 2) exit;

// Only accept items that are mixable
if (!other.can_be_mixed) exit;

// ✅ Passed conditions → add item
array_push(items, other.item_name);

// If this item was being dragged, clear it
if (global.dragging == other.id) {
    global.dragging = noone;
}

// Remove the item instance once added
instance_destroy(other);
