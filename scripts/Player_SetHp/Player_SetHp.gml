function Player_SetHp(HP){
	Flag_Set(FLAG_STATIC,"hp", HP);

	//KR不能扣掉最后1点HP
	var KR=Player_GetKr();
	if(KR>0 && KR>=HP){
		Player_SetKr(HP-1);
	}
	return HP;
}
