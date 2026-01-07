--[[
Growable structure and array for LUA scripts to use within the current object
st_lua=
{
	a_st:10
};
array_lua[0]=5;
array_lua[1]=9;
]]
--create
function create(q,v_modid)
    local v_amount=q.main_sounds_amount;
    v_amount=v_amount+1;
    q.main_sounds_amount=v_amount;
    v_amount=v_amount+1;
    
    local rows = v_amount
    local cols = 5
    local v_weapon_data_sound={};                                    --create table
    -- Loop through rows and create sub-tables
    for i = 1, rows do
      v_weapon_data_sound[i] = {}
      -- Loop through columns and assign values
      for j = 1, cols do
        v_weapon_data_sound[i][j] = 0
      end
    end
    
    
    local rows = v_amount
    local cols = 2
    local v_main_data_sound={};                                    --create table
    -- Loop through rows and create sub-tables
    for i = 1, rows do
      v_main_data_sound[i] = {}
      -- Loop through columns and assign values
      for j = 1, cols do
        v_main_data_sound[i][j] = 0
      end
    end
    
    q.main_data_sound=v_main_data_sound;
    q.weapon_data_sound=v_weapon_data_sound;
end

--[[ important variables

new_grid 			mp_grid with nonpassable terrain
grid_low 			mp_grid with slowzones
global.wall_grid	ds_grid with walls (walls objects are only on the edge of terrain, space inside is empty)

number_of_alife_mechs
mech_phy_id[i] 		starts with 1
surf_gen_map - 		contains surface id of the battle
wave_max_rising		swarm amount at rising phase
wave_max_climax		swarm amount at climax phase
wave_max_resolution	swarm amount at resolution phase
map_type			1-10
map_biohazard		0-1
map_storm			0-1
map_number			0-11 texture image
map_type			1-10 terrain type
map_task			0-6  mission type
map_mask=spr_bfgturret_mask;	texture
have_enemy_base=false;
//point A = start
point_A_x=20;
point_A_y=20;
//point B = finish
point_B_x=60;
point_B_y=60;
global.tornado_chance=0.25;		1=100% chance
global.sunstrike_chance=0.05;	1=100% chance
global.terrain_temperature=global.map_temp_wasteland;
zone_part_type_1=spr_wasteland_part_1;
zone_part_type_2=spr_wasteland_part_2;
zone_part_type_3=spr_wasteland_part_3;
]]

--step
function battle_going_start(q)	--starts before map creation
	--if start=true starts regular map creation
end

function map_progression(q)	--an alarm that activates if mechs are inside the extraction zone
	--[[
        mission_progress+=10;
	adds resources
        metallite_reward+=25;
        munillon_reward+=20;
        bjorn_reward+=50;
        skalaknit_reward+=15;
	map_task
	0-regular map
	1-city defence
	2-boss fight
	3-special satellite
	4-special nuclear powerplant
	5-special bunker
	6-special bfg
	]]
end
--regular map creation
function creating_map_start(q)	--one time trigger before the battle start
end
function creating_phy_mechs(q,q_pm,q_om)	--q_pm = obj_ally(mech in the battle),   q_om = obj_mech_item(mech card, contains IDs of all components and settings)
	--[[
	the code is at the end of the cycle
	for (var i=1; i<=number_of_alife_mechs; i+=1)
	{
		--magic
		--more magic
		sc_lua_call("creating_phy_mechs",id,mech_phy_id[i],mech_id[i]);	
	}
	]]
end
function creating_map_middle(q)
	--code after variables are assigned but before map generation, so you can change them here
end
function drawing_surf_gen_map(q)
	-- you are inside surface_set_target(surf_gen_map);
	-- first you need to clear old texture with draw_clear_alpha(c_white,0);
	-- coordinates start at the top left of the texture
	-- y is inverted
end
function creating_map_end(q)	--one time trigger before the battle
end
--



function battle_going_end(q)	--starts after map creation
end

function battle_logic(q)
	--here you can set custom swarm stage, spawners update times, music, droppods, win conditions
end


function battle_end_scout_mechs_dead(q)	--when battle ends, mechs dead. for regular scout maps
end

function battle_end_scout_win(q)	--when battle ends, mechs wiin. for regular scout maps
end

function battle_end(q)
	--here you can set ending outcome for your custom mission.
	--checks every step, but not on pause
end

function battle_retreat(q)
	--here you should update order time and set new coordinates for mechs for retreat position for your custom mission
	--activated after pressing retreat button
end

--draw
function draw(q)
end

function draw_end(q)
end