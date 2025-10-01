global.current_stage_text = "Day 2";
change_music(BackgroundMusic2);

// --== PENGECEKAN DAN PEMBUATAN ITEM DI POSISI SPESIFIK ==--

if (global.purchased_items.Caramel_syrup == true) {
    instance_create_layer(402, 416, "Items", oCaramel);
}

if (global.purchased_items.Robusta_beans == true) {
    instance_create_layer(64, 456, "Items", oRobustabeans);
}

if (global.purchased_items.Hazelnut_syrup == true) {
    instance_create_layer(352, 416, "Items", oHazelnutsyrup);
}

// Tambahkan pengecekan untuk item lain di sini dengan koordinatnya masing-masing...