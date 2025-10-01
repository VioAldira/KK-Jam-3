function reset_npc_state(npc) {
    with (npc) {
        // back to neutral
        state             = "idle";
        frame             = 0;
        wait_timer        = 0;
        
        // clear any lingering movement parameters
        duration          = 0;
        start_x           = x;  // so that any future lerp starts from current pos
        end_x             = x;
        
        // if you use these flags, clear them too
        if (variable_instance_exists(id, "has_received_coffee")) {
            has_received_coffee = false;
        }
        if (variable_instance_exists(id, "has_set_as_current")) {
            has_set_as_current  = false;
        }
        
        // for NPC 2: make sure triggered gets reset if you're respawning or re‑handing off
        if (variable_instance_exists(id, "triggered")) {
            triggered = false;
        }
        if (variable_instance_exists(id, "delay_timer")) {
            delay_timer = 300;  // or whatever your default is
        }
        
        // re‑disable global drag
        global.drag_enabled = false;
    }
}
