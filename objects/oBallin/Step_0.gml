// Trigger animation when Z is pressed
if (keyboard_check_pressed(ord("Z")) && !animation_active && !dialogue_active) {
    animation_active = true;
    frame = 0;
}

// Animate movement
if (animation_active && frame <= duration) {
    x = lerp(start_x, end_x, frame / duration);
    y = lerp(start_y, end_y, frame / duration);
    frame++;

    if (frame > duration) {
        animation_active = false;
        dialogue_active = true; // <-- trigger dialogue here
    }
}

// Optionally close the dialogue
if (dialogue_active && keyboard_check_pressed(vk_enter)) {
    dialogue_active = false;
}
