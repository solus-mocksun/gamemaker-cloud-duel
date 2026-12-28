/// @description Insert description here
// You can write your code in this editor
if (oPlayer1.y <960 and oPlayer2.y < 960){
	yy=(oPlayer1.y + oPlayer2.y)/2;
	mp_linear_step(0, yy, 20, 0);
}
else if (oPlayer1.y >= 960){
	yy= oPlayer2.y;
	mp_linear_step(0, yy, 20, 0);
}
else if(oPlayer2.y >= 960){
	yy=oPlayer1.y;
	mp_linear_step(0, yy, 20, 0);
}

if (oPlayer1.y = 1500 and score1Count ){
	score1Count=false;
	score1--;
}
else if (oPlayer1.y < 1000) score1Count = true;
if (oPlayer2.y = 1500 and score2Count){
	score2Count = false;
	score2--;
}
else if (oPlayer2.y < 1000) score2Count = true;

