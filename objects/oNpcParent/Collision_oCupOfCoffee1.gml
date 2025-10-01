if (state == "wait_for_coffee" && !other.has_received_coffee && global.current_npc == id && npc_id != 1) {
    global.score       += 300;
    audio_play_sound(Chaching, 1, false);

    with (other) {
        has_received_coffee = true;
        instance_destroy();
    }

    // both NPCs now exit to the left
    frame     = 0;
    start_x   = x;
    end_x     = x - 960;
    duration  = 120;
    state     = "exit_move";
}

