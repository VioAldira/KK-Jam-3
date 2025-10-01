if (instance_exists(oPausecontroller)) {
    oPausecontroller.visible = true;
}

with (oButtonparent) {
    visible = true;
}

if (instance_exists(oSettingsController)) {
    instance_destroy(oSettingsController);
}