function Player_SetKr(KR){
	KR=max(0,min(KR,40,Player_GetHp()-1));
	Flag_Set(FLAG_STATIC,"kr", KR);
	return KR;
}
