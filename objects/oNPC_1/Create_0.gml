// oNpc1 Create
event_inherited();            // run parent defaults

npc_id               = 1;
x                    = 1504;
y                    = 100;
start_x              = x;
end_x                = 310;
duration             = 180;

state                = "auto_move";  

order_sound = LebenonJOrder;     // or another sound for other NPCs

global.current_npc   = id;

// flags for spawning NPC2 later
global.npc2_spawned  = false;
global.npc2_id       = noone;

audio_play_sound(StoreDoorOpen, 1, false);
