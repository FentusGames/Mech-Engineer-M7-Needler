--[[
Growable structure and array for LUA scripts to use within the current object
st_lua=
{
	a_st:10
};
array_lua[0]=5;
array_lua[1]=9;
]]

-- Ensures the Needler is treated as researched/unlocked at game start.
-- (Fixes loader errors caused by stray 'end' tokens / invalid Lua.)
function create(q) -- one time script when save is loaded
	local v_shop = asset_get_index("obj_component_shop")
	if (v_shop ~= nil and v_shop.comp_wep ~= nil) then
		local idx = variable_global_get("needler_comp_num")
		if (idx ~= nil) then
			local v_item = v_shop.comp_wep[idx]
			if (v_item ~= nil) then
				v_item.researched = 1
			end
		end
	end
end

function research_done_before(q, res_number)
	-- No gating; Needler is unlocked by default.
end

-- Mech Engineer calls this after a research item is marked complete.
-- If this function is missing, the engine will throw:
--   attempt to call a nil value (field 'research_done')
-- Keep it as a no-op since we unlock the Needler at load time in create().
function research_done(q, res_number)
	-- no-op
end
