//受伤间隔
var _hit=kr_hit_cooldown>0;
if(_hit){
	kr_hit_cooldown-=1;
}

//每2帧结算一次，相当于原版的1帧
kr_inv_time+=1;
if(kr_inv_time mod 2!=0){
	exit;
}

//装备只延长已有的受伤间隔
var INV=Player_GetInvTotal();
var _period=0;
if(INV>=150){
	_period=6;
}else if(INV>=120){
	_period=8;
}else if(INV>=90){
	_period=10;
}

if(_period>0 && kr_inv_time>=_period){
	kr_inv_time=0;
	if(_hit){
		kr_hit_cooldown+=2;
	}
}

var KR=Player_GetKr();
if(KR==0){
	exit;
}

//读档或直接修改Flag后检查KR上限
var HP=Player_GetHp();
if(KR<0 || KR>40 || KR>=HP){
	KR=Player_SetKr(KR);
	if(KR==0){
		exit;
	}
}

//KR衰减，HP变化时只计时
kr_time+=1;
if(kr_prev_hp==HP){
	var _bonus=0;
	if(INV>=150){
		_bonus=1;
	}else if(INV>=120){
		_bonus=choose(0,1,1);
	}else if(INV>=90){
		_bonus=choose(0,1);
	}

	var _interval=30+10*_bonus;
	if(KR>=40){
		_interval=1+_bonus;
	}else if(KR>=30){
		_interval=2+2*_bonus;
	}else if(KR>=20){
		_interval=5+3*_bonus;
	}else if(KR>=10){
		_interval=15+5*_bonus;
	}

	if(kr_time>=_interval){
		kr_time=0;
		Player_SetKr(KR-1);
		HP=Player_SetHp(HP-1);
	}
}
kr_prev_hp=HP;
