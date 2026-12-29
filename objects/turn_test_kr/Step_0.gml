if(start = 1){
	time += 1;
	if(time = 1){
		krs = [1,2,6,10];
		for(i=0;i<4;i+=1){
			a = instance_create_depth(320-50*1.5+i*50,310,0,battle_bullet_test_kr);
			a.kr = krs[i];
		}
		pl = instance_create_depth(280,340,0,battle_platform);
		pl.sticky = true;
	}
	if(time > 1){
		pl.x = 280+sin(time/20)*10;
	}
}
