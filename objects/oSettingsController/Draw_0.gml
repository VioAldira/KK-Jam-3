
// Gambar Frame
var _gui_w = display_get_gui_width();
var _gui_h = display_get_gui_height();
draw_sprite_stretched(sMenuframe, 0, 0, 0, _gui_w, _gui_h);

// Gambar judul
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_font(fStartmenu); // Ganti dengan font Anda
draw_set_color(c_white);
draw_text(_gui_w/2, 100, "Settings");

// Volume Slider
if (instance_exists(oVolumeSlider)) {
    with (oVolumeSlider) {
        // Logika gambar yang sebelumnya ada di Draw Event slider, kini di sini
        var _x_start = x - slider_width / 2;
        draw_sprite(sSlidertrack, 0, x, y);
        var _handle_x = _x_start + (slider_width * value);
        draw_sprite(sSliderhandle, 0, _handle_x, y);
        draw_text(x, y - 40, "Volume: " + string(round(value * 100)) + "%");
    }
}

// Screen Mode
if (instance_exists(oButtonFullscreen)) {
    with (oButtonFullscreen) {
        draw_self(); // Gambar sprite tombolnya
        draw_text(x, y, "Toggle Fullscreen"); // Ganti dengan teks yang Anda inginkan
    }
}

if (instance_exists(oButtonWindowed)) {
    with (oButtonWindowed) {
        draw_self();
        draw_text(x, y, "Window 1280x720");
    }
}

//Tombol Back
if (instance_exists(oButtonBack)) {
    with (oButtonBack) {
        draw_self();
        draw_text(x, y, "Back");
    }
}

// Reset pengaturan draw untuk menghindari efek ke objek lain
draw_set_halign(fa_left);