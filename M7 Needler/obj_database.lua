--[[
Growable structure and array for LUA scripts to use within the current object
st_lua=
{
	a_st:10
};
array_lua[0]=5;
array_lua[1]=9;
]]

function create(q,v_modid)--one time script when save is loaded
	local v_file_path=(mod_info[v_modid]):gsub("obj_database.lua","");	--path to the current file
	
	--11 is the last entry in balance.ini for guns
	local v_array={};							--create table
	v_array=q.weapon_stat;						--copy array, because we can't work with it directly
	local v_array_size = #v_array + 1;
	variable_global_set("needler_num", v_array_size -  1);
	v_array[v_array_size]=ds_map_create();				--12 is the last position, but we are using 13 instead of 12 because lua starts tables with 1, not 0
	local v_map=v_array[v_array_size];
	ds_map_add(v_map,"hp",600);
	ds_map_add(v_map,"days",2);
	ds_map_add(v_map,"price_metallite",45);
	ds_map_add(v_map,"price_bjorn",10);
	ds_map_add(v_map,"price_munilon",6);
	ds_map_add(v_map,"price_skalaknit",18);
	ds_map_add(v_map,"price_staff",12);
	ds_map_add(v_map,"type","white");
	ds_map_add(v_map,"number",3);				--sprite number, doesn't matter here
	ds_map_add(v_map,"start_fire_speed",420);	--600 with full firespeed points will fill the firespeed bar completely
	ds_map_add(v_map,"start_weight",7);
	ds_map_add(v_map,"start_accuracy",1);		--in 1 degrees
	ds_map_add(v_map,"start_energy",8);
	ds_map_add(v_map,"start_damage",3);
	ds_map_add(v_map,"start_penetration",2);
	ds_map_add(v_map,"start_speed",20);
	ds_map_add(v_map,"energy_buffed",1);		--can be improved/scaled with bonus energy
	--add sprites for different gun displays
	--we are using white type, so we need 4th number in the name
	local v_spr=sprite_add(v_file_path.."sprites/needler_small.png", 0, false, false, 0,0);				--small image of a normal gun
	variable_global_set("needler_spr", v_spr);
	ds_map_add(v_map,"sprite",v_spr);																		--load sprite into ds_map
	v_spr=sprite_add(v_file_path.."sprites/needler.png", 0, false, false, 199, 134);					--big image of a normal gun
	local v_spr_next=sprite_add(v_file_path.."sprites/needler_big.png", 0, false, false, 199, 134);		--big image of a huge gun
	sprite_merge(v_spr,v_spr_next);																			--merge sprites into one
	ds_map_add(v_map,"sprite_big",v_spr);																	--load sprite into ds_map
	q.weapon_stat=v_array;						--send array back with new value
	
end

function save_game_pre_event(q)
	--saving system deletes the file and creates new one before saving new info
end

function save_game_post_event(q)
end

function load_game_pre_event(q)
	local weapon_strings = asset_get_index("obj_weapon_test"); -- Fetch obj_weapon_test
	local gun_name = "M7 NEEDLER";
end

function load_game_post_event(q)
	local v_shop = asset_get_index("obj_component_shop");
	local v_hangar_list = {};
	v_hangar_list = v_shop.hanger_mass;
	
	for i, v_hangar in ipairs(v_hangar_list) do
		if (v_hangar[2] == 4) then

			if (v_hangar[3] == variable_global_get("needler_num")) then
				v_hangar[5] = variable_global_get("needler_spr");
				v_hangar[11] = v_hangar[5];
			end;

		end;
	end;
	v_shop.hanger_mass = v_hangar_list;
end

function draw_top_menu(q)
    local weapon_strings = asset_get_index("obj_weapon_test"); -- get object id
    local v_load=weapon_strings.load_ini; 
    if (v_load == true) then  -- load only after it asigned values to 99 array values (scale it) overwise it returns nill
        local gun_name = "M7 NEEDLER"; --name
        old_name = weapon_strings.weapon_description[variable_global_get("needler_num")+1]; --we can read values from arrays, but we cannot asign them
        if (old_name == "no text") then    --check for empty cell
            local v_description_list = {};    --create empty array inside LUA
            v_description_list = weapon_strings.weapon_description; --copy description array and send it to LUA

            local gun_description = "Low-damage shard launcher. Extremely accurate. Energy scaling guidance: extra Energy points above the bar tighten aim and increase projectile steering toward targets.";
            v_description_list[variable_global_get("needler_num")+1] = gun_description; --asign value to an array inside LUA

            weapon_strings.weapon_description = v_description_list; -- return array from lua to gml and asign it
        end;
    end;
end

function draw_debug(q)

end