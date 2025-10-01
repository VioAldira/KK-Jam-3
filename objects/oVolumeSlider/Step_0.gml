var _x_start = x - slider_width / 2;
var _x_end = x + slider_width / 2;

// Jika mouse dilepas, berhenti menggeser
if (mouse_check_button_released(mb_left)) {
    dragging = false;
}

// Jika mouse ditekan di area slider, mulai menggeser
if (mouse_check_button_pressed(mb_left) && position_meeting(mouse_x, mouse_y, id)) {
    dragging = true;
}

// Jika sedang digeser
if (dragging) {
    // Ambil posisi x mouse dan batasi agar tidak keluar dari track slider
    var _new_x = clamp(mouse_x, _x_start, _x_end);

    // Ubah posisi x menjadi nilai antara 0.0 dan 1.0
    value = (_new_x - _x_start) / slider_width;

    // Atur volume master game berdasarkan nilai baru
    audio_set_master_gain(0, value);
}