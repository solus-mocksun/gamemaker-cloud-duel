/// @description Insert description here
// You can write your code in this editor



/// @description Insert description here
// You can write your code in this editor

//check how many clouds there are
var num_clouds = instance_number(oCloud);

//count up the number of frames
frames_since_cloud += 1;

//IF we've waited the max number of frames OR
//if we have less than 2 clouds
if (frames_since_cloud > frames_bt_cloud || num_clouds < 4) {
	//IF we do not have the max num of clouds
	if(num_clouds < max_clouds) {
		//create a new cloud at a random position
		var new_cloud = instance_create_layer(
			random_range(30, room_width - 30),
			random_range(400, room_height - 200),
			"Instances",
			oCloud
		)
	
		//the with structure allows us to change the scope
		//of the following variables to whatever is in the paraenthesis
		//in this case, the scope is of the newly created cloud
		with(new_cloud) {
			//count how many times we tried to change the clouds position
			var tries = 0;
			//while we've tried less than 3000 times
			//and a cloud is inside our collider
			while(tries < 3000 && collision_rectangle(
				x-60, y-40, 
				x+60, y+40, 
				oCloud, 
				false, true) != noone) {
					//set the new cloud's position to a new random position
					//and count up the num of times we've tried to get
					//a new position
					x = random_range(30, room_width - 30);
					y = random_range(400, room_height - 200);
					tries +=1;
			}
		}
	}
	//since we just made a new cloud
	//reset the counter
	frames_since_cloud = 0;
}






