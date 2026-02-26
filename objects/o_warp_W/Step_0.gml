if place_meeting(x,y,o_MC) and !instance_exists(o_warptransition){
	var inst = instance_create_depth(0,0,-9999,o_warptransition);
	inst.target_x = target_x;
	inst.target_y = target_y;
	inst.target_rm = target_rm;
	}
