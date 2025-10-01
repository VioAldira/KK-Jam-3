// Colors
var fill_col = make_color_rgb(255, 239, 170); // pale yellow
var border_col = make_color_rgb(124, 50, 30); // soft brown
var coin_col = make_color_rgb(255, 180, 100); // peachy-orange

// Box position
var box_x1 = 1116;
var box_y1 = 30;
var box_x2 = 1316;
var box_y2 = 80;
var radius = 25; // for coin size

// Draw filled rounded rectangle
draw_set_color(fill_col);
draw_roundrect_color(box_x1, box_y1, box_x2, box_y2, fill_col, fill_col, false);

// Draw border (slightly larger to simulate outline)
draw_set_color(border_col);
draw_roundrect(box_x1, box_y1, box_x2, box_y2, true); // outline only

// Draw 2 coins (circles) overlapping on the left
draw_set_color(coin_col);
draw_circle(box_x1 + 28, (box_y1 + box_y2)/2, 12, false); // back coin
draw_circle(box_x1 + 38, (box_y1 + box_y2)/2, 12, false); // front coin

// Draw score text
draw_set_color(border_col);
draw_set_halign(fa_left);
draw_set_valign(fa_middle);
draw_text(box_x1 + 60, (box_y1 + box_y2)/2, " " + string(global.score));
