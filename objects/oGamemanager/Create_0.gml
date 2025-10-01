// Inisialisasi skor jika belum ada
if (!variable_global_exists("score")) {
    global.score = 0;
}

if (!variable_global_exists("drag_enabled")) {
    global.drag_enabled = false;
}

// Inisialisasi variabel lain yang bersifat global dan persisten
global.current_music = noone;
global.current_npc = noone;
global.has_received_coffee = false;
// Inisialisasi struct untuk melacak item yang dibeli
// Kunci (misal: "kopi") akan digunakan untuk identifikasi
global.purchased_items = {
    Caramel_syrup: false,
    Robusta_beans: false,
    Hazelnut_syrup: false
};

global.current_stage_text = "";