// Gambar sprite item itu sendiri
draw_self();

// Gambar nama dan harga di bawah sprite
draw_set_halign(fa_center);
draw_set_valign(fa_top);
draw_set_color(c_white);
draw_text(x, y + 50, item_name);
draw_text(x, y + 80, "Price: " + string(item_price));

// Cek apakah item sudah dibeli
if (global.purchased_items[$ item_id] == true) {
    draw_set_color(c_red);
    draw_text(x, y + 110, "OWNED");
} else {
    // Gambar tombol "Beli" jika belum dibeli
    draw_sprite(sBuy, 0, button_x, button_y);
}