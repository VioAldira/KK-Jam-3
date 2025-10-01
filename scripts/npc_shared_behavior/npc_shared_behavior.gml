/// @description npc_shared_behavior()
function npc_shared_behavior() {
    // only the active NPC runs
    if (global.current_npc != id) return;

    switch (state) {

        // 1) walk in to counter
        case "auto_move":
            if (frame < duration) {
                x = lerp(start_x, end_x, frame / duration);
                frame++;
            } else {
                audio_play_sound(order_sound, 1, false);
                state = "wait_choice";    // show GUI
            }
            break;

        // 2) prompt A/B
        case "wait_choice":
            if (keyboard_check_pressed(ord("A"))) {
                global.score       += 100;
                audio_play_sound(Prowler, 1, false);
                state               = "wait_for_coffee";
                global.drag_enabled = true;
            }
            else if (keyboard_check_pressed(ord("B"))) {
                global.score       -= 50;
                audio_play_sound(GETOUT, 1, false);
                // prepare exit
                frame     = 0;
                start_x   = x;
                end_x     = x + 1120;
                duration  = 180;
                state     = "exit_move";
            }
            break;

        // 3) sit still until coffee arrives
        case "wait_for_coffee":
            // idle here; collision flips you into exit_move
            break;

        // 4) exit (either after B or after coffee)
        case "exit_move":
            if (frame < duration) {
                x = lerp(start_x, end_x, frame / duration);
                frame++;
            } else {
                // if NPC1 just finished, spawn NPC2 now
                if (npc_id == 1 && !global.npc2_spawned) {
                    // 🔑 spawn your actual NPC2 object here:
                    var new_npc = instance_create_layer(x, y, "NPC", oNPC_2);
                    global.npc2_id      = new_npc;
                    global.current_npc  = new_npc;
                    global.npc2_spawned = true;

                    // init NPC2 into its own auto_move
                    with (new_npc) {
                        state     = "auto_move";
                        frame     = 0;
                        start_x   = x;
                        end_x     = 512;
                        duration  = 180;
                    }
                } 
                else {
				    if (npc_id == 2) {
				        // NPC2 finished all behavior — go to the next room
				        room_goto(rShop);
				    } else {
				        state = "done";
				    }
				}
            }
            break;

        // 5) done – no more behavior
        case "done":
        default:
            break;
    }
}
