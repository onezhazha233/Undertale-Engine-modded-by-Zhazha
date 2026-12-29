global.is_moving = 0
global._inv = 0

kr_time = 0
kr_prev_hp = undefined
kr_inv_time = 0
kr_hit_cooldown = 0

//KR弹共用受伤间隔
TryKrHit = function(_bullet,_soul){
	if(kr_hit_cooldown>0 || _bullet.dmg<=0 || Player_GetHp()<=0){
		return;
	}

	// 碰撞发生在 End Step 之前，按当前灵魂的规则即时判断。
	var _group=_bullet.kr_type;
	if(_group==BATTLE_KR_TYPE.BLUE || _group==BATTLE_KR_TYPE.ORANGE){
		var _moving=_soul.IsMoving();
		if(_group==BATTLE_KR_TYPE.BLUE && !_moving){
			return;
		}
		if(_group==BATTLE_KR_TYPE.ORANGE && _moving){
			return;
		}
	}

	//菜单骨至少保留1点HP
	if(_group==BATTLE_KR_TYPE.MENU || _group==BATTLE_KR_TYPE.MENU_BOTTOM){
		if(!_soul.IsShown()){
			return;
		}
		var HP=Player_GetHp();
		Player_Hurt(min(_bullet.dmg,max(0,HP-1)));
		if(_group==BATTLE_KR_TYPE.MENU && HP>=60){
			Player_HurtKr(1);
		}
	}else{
		Player_Hurt(_bullet.dmg);
		Player_HurtKr(_bullet.kr);
		if(_bullet.kr>=3){
			_bullet.kr=2;
		}
	}

	kr_hit_cooldown=2;
	audio_stop_sound(snd_hurt);
	audio_play_sound(snd_hurt,0,false);
}

heal_cycle = 0
heal_state_prev = BATTLE_STATE.MENU
heal_done = false
