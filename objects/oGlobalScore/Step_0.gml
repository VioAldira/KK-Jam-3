if (keyboard_check_pressed(vk_escape)) {
    if (!instance_exists(oPausecontroller)) {
        instance_create_layer(0, 0, "Items", oPausecontroller);
    }
}