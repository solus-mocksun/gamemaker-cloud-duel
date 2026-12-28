/// @description Insert description here
// You can write your code in this editor


if (image_index == 2){
	image_speed =0;
	image_index =2;
	
}

if (isAlive == false){
	image_speed =1;
}

if (image_index == 6 ) {audio_play_sound(hit_cloud, 10, false);
	instance_destroy(self); 
}

alive_timer +=1;

if (alive_timer > 200){
	instance_change(next_cloud,true);
}
