draw_self(); // Always draw the object first

if (dialogue_active) {
    // Draw dialogue box and text
    var box_left = 100;
    var box_top = 300;
    var box_right = 540;
    var box_bottom = 360;

    var center_x = (box_left + box_right) / 2;
    var center_y = (box_top + box_bottom) / 2;

    draw_set_color(c_black);
    draw_rectangle(box_left, box_top, box_right, box_bottom, false);

    draw_set_color(c_white);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_text(center_x, center_y, "Hello! Welcome to the game!");
}
