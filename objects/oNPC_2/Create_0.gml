// oNpc2 Create
event_inherited();            // run parent defaults

npc_id               = 2;
x                    = 1504;
y                    = 96;
start_x              = x;
end_x                = 512;     // counter spot if you ever walk it in
duration             = 180;

state                = "idle";  // <-- important: no auto_move here

order_sound = IzukuMidoriya;     // or another sound for other NPCs

audio_play_sound(StoreDoorOpen, 1, false);
