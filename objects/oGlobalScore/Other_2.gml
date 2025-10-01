if (!variable_global_exists("score")) {
    global.score = 0;
}
// ...dan semua inisialisasi global lainnya...
global.drag_enabled = false;
global.current_npc = noone;
global.has_received_coffee = false;
global.current_music = noone;
global.purchased_items = { /* ... item Anda ... */ 
	ArabicaBeans: false,
    Milk: false,
    
    // --- TAMBAHKAN ITEM BARU DI SINI ---
    Caramel_syrup: false,
    Robusta_beans: false,
    Hazelnut_syrup: false
	};