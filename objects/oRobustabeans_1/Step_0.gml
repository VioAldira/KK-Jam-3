
if (global.purchased_items[$ item_id] == true) {
    exit; 
}


var btn_w = sprite_get_width(sBuy);
var btn_h = sprite_get_height(sBuy);
var btn_x1 = button_x - btn_w / 2;
var btn_y1 = button_y - btn_h / 2;
var btn_x2 = button_x + btn_w / 2;
var btn_y2 = button_y + btn_h / 2;


if (mouse_check_button_pressed(mb_left)) {
    if (point_in_rectangle(mouse_x, mouse_y, btn_x1, btn_y1, btn_x2, btn_y2)) {

  
        if (global.score >= item_price) {
            global.score -= item_price;
            global.purchased_items[$ item_id] = true; 
            audio_play_sound(ItemPurchased, 1, false);
        } else {
            audio_play_sound(PurchaseFail, 1, false);
        }
    }
}