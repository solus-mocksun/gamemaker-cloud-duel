/// @description Insert description here
// You can write your code in this editor

global.pSystem = part_system_create_layer(layer, false);

global.stars = part_type_create();
part_type_sprite(global.stars,Sprite9,0,0,1);
part_type_size(global.stars, 0.2, 0.5, 0, 0);
part_type_alpha2(global.stars, 1, 1);
part_type_speed(global.stars, 1, 1, 0, 0);
part_type_direction(global.stars, 0, 359, 0, 0);
part_type_blend(global.stars, 1);
part_type_life(global.stars, 15, 60);
stared_counter = 0;