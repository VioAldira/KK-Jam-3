
instance_create_layer(room_width / 2, room_height / 2, "UI_Game", oSettingsController);


if (instance_exists(oPausecontroller)) {
    oPausecontroller.visible = false;
}


with (oButtonparent) {
    visible = false;
}