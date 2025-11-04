local function get_setting(player_index, name)
	if player_index ~= nil then
		local player = game.players[player_index]
		if player then
			local val = settings.get_player_settings(player)[name]
			if val then return val.value end
		end
	end
    local startup_val = settings.startup[name]
    return startup_val and startup_val.value
end

local function signal_from_option(option)
    if option == "Each" then
        return {type = "virtual", name = "signal-each"}
    elseif option == "Any" then
        return {type = "virtual", name = "signal-any"}
    elseif option == "Every" then
        return {type = "virtual", name = "signal-every"}
    end
    return nil
end

local function is_empty_combinator(entity)
    if not entity or not entity.valid then return false end
    local behavior = entity.get_control_behavior()
    if not behavior then return false end

	if entity.get_circuit_network(defines.wire_connector_id.circuit_red) or entity.get_circuit_network(defines.wire_connector_id.circuit_red) then
		return false
	end

    local params = behavior.parameters
    if not params then return true end
    if params.first_signal or params.output_signal then return false end
    return true
end

local function setup_combinator(entity, player_index)
    if not is_empty_combinator(entity) then return end

    local behavior = entity.get_control_behavior()
    if not behavior then return end

    if entity.name == "arithmetic-combinator" then
        local input_opt = get_setting(player_index, "acs-arith-input-player") or get_setting(nil, "acs-arith-input-default")
        local output_const_opt = get_setting(player_index, "acs-arith-output-constant-player") or get_setting(nil, "acs-arith-output-constant")

        local input_signal = signal_from_option(input_opt)
        local out_const = tonumber(output_const_opt) or 0

		if input_signal or output_const_opt then
			if input_signal then 
				behavior.parameters = {
					operation = "*",
					first_signal = input_signal,
					second_constant = 1,
					output_signal = input_signal,
				}
				
				if output_const_opt ~= "Keep 0" then
					behavior.parameters.second_constant = out_const
				end
			end
		end
    elseif entity.name == "decider-combinator" then
        local input_opt = get_setting(player_index, "acs-decider-input-player") or get_setting(nil, "acs-decider-input-default")
        local output_1_opt = get_setting(player_index, "acs-decider-output-1-player") or get_setting(nil, "acs-decider-output-1")

        local input_signal = signal_from_option(input_opt)
		if input_signal or output_const_opt then 
			if input_signal then 
				behavior.parameters = {
					comparator = ">",
					first_signal = input_signal,
					constant = 0,
					output_signal = input_signal,
		--            copy_count_from_input = not output_1_opt
				}
				
				if output_1_opt then
					behavior.parameters.constant = 1
					behavior.parameters.copy_count_from_input = false
				end			
			end			
        end
    end
end

local function on_built_entity(event)
    local entity = event.created_entity or event.entity
    if not entity or not entity.valid then return end
    if entity.name == "arithmetic-combinator" or entity.name == "decider-combinator" then
        setup_combinator(entity, event.player_index)
    end
end

script.on_event({
    defines.events.on_built_entity
}, on_built_entity)
