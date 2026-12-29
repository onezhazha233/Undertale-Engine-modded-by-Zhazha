function Player_Hurt(DAMAGE){
	if(DAMAGE<0){
		return Player_Heal(-DAMAGE);
	}

	Player_SetHp(max(0,Player_GetHp()-DAMAGE));
	return true;
}
