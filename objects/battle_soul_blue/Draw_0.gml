event_inherited();

draw_text(0,0,"touching_ceiling:"+string(touching_ceiling));
draw_text(0,20,"touching_ceiling:"+string(jump_state));
draw_text(0,40,"touching_ceiling:"+string(on_board));
draw_text(0,60,"touching_ceiling:"+string(move));
draw_text(0,80,"moving:"+string(IsMoving()));
draw_text(0,100,"press q to change dir");


if(keyboard_check_pressed(ord("Q"))){
	dir+=90;
	dir=dir mod 360;
}