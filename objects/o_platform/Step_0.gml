/// @description Insert description here
// You can write your code in this editor



if(o_char.started){
	timer-=1;
}
if(timer<=0){
	timer=time;
	time-=1;
	x=o_char.x;
	y=o_char.y;
	while(place_meeting(x,y,o_char)){
		x=random(room_width-48);
		y=random(room_height/2-24)+room_height/2;
	}
	x=floor(x);
	y=floor(y);
	audio_play_sound(sfx_move,0,false);
}
