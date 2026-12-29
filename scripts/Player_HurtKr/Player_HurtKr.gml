///@arg kr
function Player_HurtKr(KR){
	Player_SetKr(Player_GetKr()+max(KR,0));
	return true;
}
