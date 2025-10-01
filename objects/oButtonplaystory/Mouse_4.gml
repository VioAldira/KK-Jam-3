/// @DnDAction : YoYo Games.Instances.Inherit_Event
/// @DnDVersion : 1
/// @DnDHash : 21A3FECA
event_inherited();

/// @DnDAction : YoYo Games.Instances.Set_Sprite
/// @DnDVersion : 1
/// @DnDHash : 2BE5918D
/// @DnDArgument : "imageind" "1"
/// @DnDArgument : "spriteind" "sStorymode"
/// @DnDSaveInfo : "spriteind" "sStorymode"
sprite_index = sStorymode;
image_index = 1;

/// @DnDAction : YoYo Games.Rooms.Go_To_Room
/// @DnDVersion : 1
/// @DnDHash : 6B71A602
/// @DnDArgument : "room" "rGame"
/// @DnDSaveInfo : "room" "rGame"
room_goto(rGame);