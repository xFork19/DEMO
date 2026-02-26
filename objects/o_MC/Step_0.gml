right_key = keyboard_check(vk_right) ||keyboard_check(ord("D"));
left_key = keyboard_check(vk_left) || keyboard_check(ord("A"));
up_key = keyboard_check(vk_up) || keyboard_check(ord("W"));
down_key = keyboard_check(vk_down) || keyboard_check(ord("S"));


xspd = 1.5*(right_key - left_key);
yspd = 1.5*(down_key - up_key);

//sprint
if keyboard_check_pressed(vk_shift){mspd=mspd*2;image_speed*=1.5}
if keyboard_check_released(vk_shift){mspd=mspd/2;image_speed/=1.5}


//spriteface
if yspd==0{
	if xspd>0 {face=W_RIGHT};
	if xspd<0 {face=W_LEFT};
	sprite_index = w_sprite[face];
}
else if xspd==0{
	if yspd>0{face=W_FRONT};
	if yspd<0 {face=W_BACK};
	sprite_index = w_sprite[face];
}

if xspd ==0 and yspd==0{
	if keyboard_check_released(vk_up) {face=BACK};
	if keyboard_check_released(vk_down) {face=FRONT};
	if keyboard_check_released(vk_right){face=RIGHT};
	if keyboard_check_released(vk_left){face=LEFT};
	sprite_index = sprite[face];
}

//diagonal
if xspd !=0 and yspd !=0 {
	xspd*=.707
	yspd*=.707
	};
//colisions
if place_meeting(x+xspd,y,o_wall)==true
	{
		xspd=0
	}
if place_meeting(x,y+yspd,o_wall)==true
	{
		yspd=0
	}

//position
x+=xspd*mspd;
y+=yspd*mspd;

//debug
if place_meeting(x,y,o_wall){
	for (var i =0; i<1000; i++){
		//N
		if (!place_meeting(x,y-i,o_wall)) {y-=i;break;}
		//NW
		if (!place_meeting(x-i,y-i,o_wall)) {y-=i;x-=i;break;}
		//NE
		if (!place_meeting(x+i,y-i,o_wall)) {y-=i;x+=i;break;}
		//S
		if (!place_meeting(x,y+i,o_wall)) {y+=i;break;}
		//SE
		if (!place_meeting(x+i,y+i,o_wall)) {y+=i;x+=i;break;}
		//SW
		if (!place_meeting(x-i,y+i,o_wall)) {y+=i;x-=i;break;}
		//E
		if (!place_meeting(x+i,y,o_wall)) {x+=i;break;}
		//W
		if (!place_meeting(x-i,y,o_wall)) {x-=i;break;}
	}
}

//depth
depth = -bbox_bottom;