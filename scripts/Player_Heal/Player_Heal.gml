function Player_Heal(HEAL){
	if(HEAL<0){
		return Player_Hurt(-HEAL);
	}

	//治疗不抵消KR
	Player_SetHp(min(Player_GetHp()+HEAL,Player_GetHpMax()));
	return true;
}
