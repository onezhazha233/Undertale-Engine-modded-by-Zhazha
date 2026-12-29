//敌人初始化后再记录开战HP
if(is_undefined(kr_prev_hp)){
	kr_prev_hp = Player_GetHp();
}

var _armor = Item_GetArmor();
if(/*_armor == item_stained_apron || */_armor == item_temy_armor){
	if(Battle_GetState() == BATTLE_STATE.MENU){
		if(heal_state_prev != BATTLE_STATE.MENU){
			heal_cycle += 1;
			heal_done = false;
		}
		if(heal_cycle % 2 == 1 && !heal_done){
			heal_done = true;
			var _hp = Player_GetHp();
			if(_hp < Player_GetHpMax()){
				Player_Heal(1);
				audio_play_sound(snd_item_heal,0,0);
			}
		}
	}
	heal_state_prev = Battle_GetState();
}
