/// @description Insert description here
// You can write your code in this editor
if(started){
score++;
}
right=keyboard_check(vk_right) or keyboard_check(ord("D"));
left=keyboard_check(vk_left) or keyboard_check(ord("A"));

jump=keyboard_check_pressed(vk_space) or keyboard_check_pressed(vk_up) or keyboard_check_pressed(ord("W"));

if(jump and !started){
	started=true;	
	score=0;
}

xdir=right-left;

xspd+=accel*xdir;

xspd=move_towards_zero(xspd,fric);
xspd=clamp(xspd,-mspd,mspd);

if(place_free(x,y+1)){
	yspd+=grav;
}else{
	jumpCounter=jumpCount;
	coyoteTimer=coyoteTime;
}

coyoteTimer-=1;
if(jump){
	if(coyoteTimer>0){
		yspd=-jumpSpd;
		coyoteTimer=0;
		audio_play_sound(sfx_jump,0,false);
	}else if(jumpCounter>0){
		jumpCounter--;
		yspd=-jumpSpd;
		audio_play_sound(sfx_jump,0,false);
	}
}

while((!place_free(x+xspd,y) or x+xspd<0 or x+xspd>room_width-24) and xspd!=0){
	xspd=move_towards_zero(xspd,00.1);
}
x+=xspd;
while(!place_free(x,y+yspd) and yspd!=0){
	yspd=move_towards_zero(yspd,0.01);
}
y+=yspd;


if(xdir!=0){
	dir=xdir;
	image_speed=1;
}else{
	image_speed=0;	
	image_index=0;
}
if(place_free(x,y+1)){
	image_speed=0;
	sprite_index=s_char_jump;
	image_index=yspd>0
}else{
	sprite_index=s_char_walk;	
}

if(y>room_height+16){
	global.highscore=max(global.highscore,score);
	audio_play_sound(sfx_die,0,false);
	room_restart();	
}