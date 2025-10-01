// Remove visual empty cup
with (oCupClone) {
    instance_destroy();
}

// Spawn finished coffee cup
instance_create_layer(x, y, "Items", oCheapBlackcoffee);

// Reset machine state
items = [];
has_cup = false;


