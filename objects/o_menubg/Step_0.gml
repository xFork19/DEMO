up_key = keyboard_check_pressed(vk_up);
down_key = keyboard_check_pressed(vk_down);
accept_key = keyboard_check_pressed(vk_enter);

pos+=down_key-up_key;

//op length in current menu
op_length = array_length(option[menu_level]);

if (pos>=op_length){pos=0}
if (pos<0){pos=op_length-1};

if accept_key{
	var _sml = menu_level;
	switch(menu_level){
		//menu
		case 0:
			switch(pos){
				//start
				case 0: room_goto_next(); break;
				//settings
				case 1: menu_level=1; break;
				//save_files
				case 2: break;
				//quit game
				case 3: game_end();
			}
			break; 
		case 1:
			switch(pos){
				//Brightness
				case 0: break;
				//Volume
				case 1: break;
				//Controls
				case 2: break;
				//Window Size
				case 3: break;
				//Return
				case 4: menu_level=0; break;
			}
			break;
	}
	if _sml!=menu_level{pos=0};
	//correct op length
	op_length = array_length(option[menu_level]);
}
