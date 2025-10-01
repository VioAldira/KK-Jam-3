var _centerX = camera_get_view_x(view_camera[0]) + (camera_get_view_width(view_camera[0]) / 2);
var _centerY = camera_get_view_y(view_camera[0]) + (camera_get_view_height(view_camera[0]) / 2);

// 1. Gambar latar belakang pop-up
draw_sprite(sMenuframe, 0, _centerX, _centerY);

draw_sprite(sCheapblackcoffee, 0, _centerX - 190, _centerY - 160);
draw_sprite(sMachiatto, 0, _centerX - 190, _centerY - 40);
draw_sprite(sLatte, 0, _centerX - 190, _centerY + 80);
draw_sprite(sCappucino, 0, _centerX - 190, _centerY + 220);

// 2. Gambar isi list (teks)
draw_set_halign(fa_left); // Rata kiri
draw_set_valign(fa_top); // Rata atas
draw_set_font(fStartmenu); // Ganti dengan font Anda
draw_set_color(c_black); // Ganti dengan warna teks Anda

// Tulis setiap item list. Sesuaikan posisi x dan y agar pas di dalam background.
draw_text(_centerX - 140, _centerY - 200, "Cheap Black Coffee\n Sachets Black Coffee, yang diseduh dengan\n air panas.\n characteristic: bitter, hot, strong ");
draw_text(_centerX - 140, _centerY - 80, "Macchiato\n Arabica yang dihaluskan kemudian diekstrak\n menggunakan air panas, dan dicampur dengan milk.\n characteristic: less bitter, hot");
draw_text(_centerX - 140, _centerY + 40, "Latte\n Arabica yang dihaluskan kemudian diekstrak\n menggunakan air panas, dicampur dengan\n milk dan creamer.\n characteristic: sweet, hot, creamy");
draw_text(_centerX - 140, _centerY + 180, "Classic Cappuccino\n Arabica yang dihaluskan kemudian diekstrak\n menggunakan air panas, dicampur dengan\n milk, dan di taburi cocoa powder diatasnya.\n characteristic: less bitter, hot, creamy");