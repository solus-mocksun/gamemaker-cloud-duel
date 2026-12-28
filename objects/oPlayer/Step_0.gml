/// @description Insert description here
// You can write your code in this editor

/// @description Insert description here
// You can write your code in this editor

//slow the player down on the x-axis
x_vel *= 0.9

//adding gravity to the y velocity
y_vel += grav;

if (y_vel <-70) y_vel =-70;

//r = remainder
//add the current speed to the leftover
//speed from the last frame
r_y += y_vel;
r_x += x_vel;

//round the velocity
//these are the pixels we're moving this frame
var to_move_y = round(r_y);
var to_move_x = round(r_x);

//remove the rounded amount so that we have the leftover speed
r_y -= to_move_y;
r_x -= to_move_x;

//find the distance between the player and the walls
var dist_to_r_wall = room_width - x - 50;
var dist_to_l_wall = x - 8;

//if we've hit the right wall
if(to_move_x >= dist_to_r_wall) {
	//nudge the player to the left
	audio_play_sound(hit_wall, 10, false);
	x = room_width - 55;
	//reverse our velocity
	x_vel = abs(x_vel) * -1;
	//reset the remainder variable
	r_x = 0;
} else if(to_move_x < -dist_to_l_wall) {
	//if we've hit the left wall
	audio_play_sound(hit_wall, 10, false);
	//nudge to the right
	x = 17; 
	//reverse the velocity
	x_vel = abs(x_vel);
	//reset the remainder variable
	r_x = 0;
} else {
	//otherwise
	//move however much we need to move this frame
	x += to_move_x;
}

//find the y direction that we're moving
var dir = sign(to_move_y);



while(to_move_y != 0) {
	//track IF we've collided w/ anything
	var colliding = false;
	//track what instance we have collided with
	var collidewith = noone;
	
	//check for collisions if we're moving downward
	if(dir >= 0) {
		//set to a player that may be one pixel beneath me
		var past_col = collidewith;
		collidewith = instance_place(x, y + dir, oPlayer);
		
		//if we've collided w/ a player
		if(collidewith != noone) {
			//if we're not already overlapping w/ that player
			if(past_col != collidewith) {
				//track that we've hit something
				colliding = true;
				//bounce  the other player down
				if (y<collidewith.y)
				collidewith.got_hit = true;
				else got_hit=true;
				//collidewith.y_vel = max(0, collidewith.y_vel + 2);
			
			}
		} else {
		
			//set to a cloud that may be one pixel beneath me
			var past_col = collidewith;
			collidewith = instance_place(x, y + dir, oCloud);
			//if we're going to collide w/ a cloud
			if(collidewith != noone) {
				//and if we've not already overlapped w/ that burger
				if(past_col != collidewith) {
					//track that we've hit something
					colliding = true;
					collidewith.isAlive = false;
				}
			}
		}
		
	}
	
	// if we're NOT colliding w/ anything
	if(!colliding or got_hit) {
		//move one pixel in the direction we're moving
		y += dir;
		//remove that pixel from the pixels we're tracking this frame
		to_move_y -= dir;
	} else {
		
		//if we did collide w/ something
		//move one pixel in the direction we've moving
		y = y + dir;
		//change our y velocity to the bouncing velocity
		y_vel = bounce_vel;
		//reset our remaining pixels to move
		//(since we're bouncing in another direction, we don't care about the leftovers)
		r_y = 0;
		//break out of this while loop
		break;
	}
}

//if we hit the left key
if(keyboard_check(left_key)) {
	//decrease our x velocity by the acceleration
	x_vel -= accel;
}
//if we hit the right eye
if(keyboard_check(right_key)) {
	//increase our x velocity by the acceleration
	x_vel += accel;
}

if (got_hit){
	y_vel = max(0, y_vel + 2);
}

//DO ANIMATION:
//animation frames:
// 0: up left
// 1: mid left
// 2: down left
// 3: mid left
// 4: up right
// 5: mid right
// 6: down right
// 7: mid right
if (sign (to_move_x) = -1){
	if (sign(dir) = -1)	{
		if (image_index = 2) image_index +=1;
		else image_index = 0;
		
	}
	else if (sign(dir) = 1){
		if (image_index = 0) image_index +=1;
		else image_index = 2;
	}
}
else if (sign (to_move_x) = 1){
	if (sign(dir) = -1)	{
		if (image_index = 6) image_index +=1;
		else image_index = 4;
		
	}
	else if (sign(dir) = 1){
		if (image_index = 4) image_index +=1;
		else image_index = 6;
	}
}
else {
	if (image_index < 4){
			if (sign(dir) = -1)	{
		if (image_index = 2) image_index +=1;
		else image_index = 0;
		
	}
	else if (sign(dir) = 1){
		if (image_index = 0) image_index +=1;
		else image_index = 2;
	}
	}
	else if (image_index >3 ){
		if (sign(dir) = -1)	{
		if (image_index = 6) image_index +=1;
		else image_index = 4;
		
	}
	else if (sign(dir) = 1){
		if (image_index = 4) image_index +=1;
		else image_index = 6;
	}
	}
	
}

// JUMP BACK UP

if (y>1000) {
	if (fristtime){
		show_debug_message("DOWN");
		part_particles_create(global.pSystem,x,900,global.stars,5);
		audio_play_sound(goes_down,10,false);
		fristtime=false;
	}
	if (reset_timer < 100){
		got_hit = false;
		y=1500;
	}
	else{
	y=960;
	audio_play_sound(goes_up, 10, false);
	y_vel = -25//random_range(-50,-10);//-max(0, y_vel + 2);
	x=random_range(100,860);
	x_vel = random_range(-40,40);
	reset_timer=0;
	fristtime=true;
	}
	reset_timer+=1;
}

