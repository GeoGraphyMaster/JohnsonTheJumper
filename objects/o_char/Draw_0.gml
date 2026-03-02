/// @description Insert description here
// You can write your code in this editor

draw_set_font(font_score);

draw_set_color(make_color_rgb(22,22,22));
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_text(room_width/2,room_height/2,floor(score/60));

draw_sprite_ext(sprite_index,image_index,x+12-dir*12,y,dir,1,0,c_white,1);

if(!started){
	draw_set_font(font_instruction);
	draw_text(room_width/2,16,"SPACE TO START");	
	draw_text(room_width/2,64,"JOHNSON THE JUMPER");
	draw_text(room_width/2,room_height/2+32,"HIGHSCORE: "+string(floor(global.highscore/60)));
}