--[[
Growable structure and array for LUA scripts to use within the current object
st_lua=
{
	a_st:10
};
array_lua[0]=5;
array_lua[1]=9;
]]

	--[[
	all comp_type
	
	case 1://mech
	case 2://cabin
	case 3://motor
	case 4://weapon
	case 5://reactor
	case 6://injector
	case 7://piston
	case 8://kernel
	case 9://safety
	case 10://magnet
	case 11://solenoid
	case 95:// armor_layer_middle
	case 96:// armor_layer_end
	case 97: //rocket
	case 98: //beacon
	case 99: //city parts
	]]
	
--production menu
	
function create(q,v_modid)--one time script when save is loaded

	--weapon
	local v_comp_data_num = variable_global_get("needler_num");
	local v_comp_wep={};							--create table
	v_comp_wep=q.comp_wep;							--copy array, because we can't work with it directly.
	local v_array_size = #v_comp_wep;
	local v_index=asset_get_index("obj_component");
	variable_global_set("needler_comp_num", v_array_size + 1);
	v_index=instance_create_depth(q.weapon_start_x+95*4,q.weapon_start_y,-500,v_index);
	v_comp_wep[v_array_size+1]=v_index;
	v_index.comp_type=4;						--weapon
	v_index.comp_data_type=v_comp_data_num;		--number in database
	v_index.logo=-4; 							--auto assign based on obj_database info
	v_index.size=1;								--1 or 5
	v_index.researched=1;		--already researched (unlocked by default)
	
	q.comp_wep=v_comp_wep;							--send array back
	
end


function update_prices(q)	--update information when item is picked, after example code
end

function done(q,i)	--if component is read. i=number of the hangar to check (from 1 to 10) to check. checking hanger_mass 2d massive. yes, it's misspelled
end

function draw_item_text(q,cut_item_type)	--draw when item is placed on the table to watch its stats
	

end