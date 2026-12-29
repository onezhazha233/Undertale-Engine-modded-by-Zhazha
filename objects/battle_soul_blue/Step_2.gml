event_inherited();

if(Battle_GetState()==BATTLE_STATE.IN_TURN && moveable && IsOnStickyPlatform()){
	x+=inst_plat.x-inst_plat.xprevious;
	y+=inst_plat.y-inst_plat.yprevious;
}

global.is_moving=IsMoving();
