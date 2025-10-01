// Remove visual empty cup
with (oCupClone) {
    instance_destroy();
}

// Spawn finished coffee cup
instance_create_layer(1088, 576, "Items", oArabicaBase);

// Reset machine state
items = [];
has_cup = false;


