depth=DEPTH_BATTLE.SOUL;
image_speed=0;

follow_board=false;

// 默认按本帧位移判断，忽略微小的坐标误差。不同灵魂可覆盖 IsMoving。
HasMoved = function(){
	return abs(x-xprevious)>0.01 || abs(y-yprevious)>0.01;
}
IsMoving = HasMoved;

//灵魂绘制和菜单骨判定
IsShown = function(){
	if(!visible){
		return false;
	}

	var STATE=Battle_GetState();
	if(STATE==BATTLE_STATE.MENU){
		var MENU=Battle_GetMenu();
		return MENU!=BATTLE_MENU.FIGHT_AIM && MENU!=BATTLE_MENU.FIGHT_ANIM && MENU!=BATTLE_MENU.FIGHT_DAMAGE;
	}
	return STATE==BATTLE_STATE.IN_TURN || STATE==BATTLE_STATE.TURN_PREPARATION;
}
