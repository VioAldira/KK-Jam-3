instance_deactivate_object(oButtonresume);
instance_deactivate_object(oButtonpausesettings);
instance_deactivate_object(oButtonmenuquit);

instance_create_layer(room_width/2, 200, "UI_Game", oVolumeSlider);
instance_create_layer(room_width/2, 350, "UI_Game", oButtonFullscreen);
instance_create_layer(room_width/2, 420, "UI_Game", oButtonWindowed);
instance_create_layer(room_width/2, 550, "UI_Game", oButtonBack);