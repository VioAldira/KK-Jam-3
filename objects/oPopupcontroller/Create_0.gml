var _centerX = camera_get_view_x(view_camera[0]) + (camera_get_view_width(view_camera[0]) / 2);
var _centerY = camera_get_view_y(view_camera[0]) + (camera_get_view_height(view_camera[0]) / 2);

instance_create_layer(_centerX + 180, _centerY - 270, "UI_Game", oClosebutton);
