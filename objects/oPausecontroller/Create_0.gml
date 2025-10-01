instance_deactivate_all(true);


var _centerX = camera_get_view_x(view_camera[0]) + (camera_get_view_width(view_camera[0]) / 2);
var _centerY = camera_get_view_y(view_camera[0]) + (camera_get_view_height(view_camera[0]) / 2);

instance_create_layer(_centerX, _centerY - 80, "Items", oButtonresume);
instance_create_layer(_centerX, _centerY, "Items", oButtonpausesettings);
instance_create_layer(_centerX, _centerY + 80, "Items", oButtonmenuquit);