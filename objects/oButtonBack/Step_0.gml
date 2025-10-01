if (keyboard_check_pressed(vk_escape)) {
    if (!instance_exists(oPausecontroller) && !instance_exists(oSettingsController)) {
        instance_create_layer(0, 0, "UI_Layer", oSettingsController);
    }
}