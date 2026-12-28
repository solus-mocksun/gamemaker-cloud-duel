/// @description Insert description here
// You can write your code in this editor

if (oPlayer1.got_hit = true and stared_counter == 0){
	show_debug_message("HIT");
	audio_play_sound(hit_player, 10, false);
	part_particles_create(global.pSystem,oPlayer1.x,oPlayer1.y,global.stars,5);
	stared_counter=30;
}
if (oPlayer2.got_hit = true and stared_counter == 0){
	show_debug_message("HIT");
	audio_play_sound(hit_player, 10, false);
	part_particles_create(global.pSystem,oPlayer2.x,oPlayer2.y,global.stars,5);
	stared_counter=30;
}


stared_counter-=1; 
if (stared_counter<=0) stared_counter=0;

