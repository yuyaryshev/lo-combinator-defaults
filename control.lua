local function signal_from_option(option)
    if option == "Each" then
        return {type = "virtual", name = "signal-each"}
    elseif option == "Any" then
        return {type = "virtual", name = "signal-anything"}
    elseif option == "Every" then
        return {type = "virtual", name = "signal-everything"}
    end
    return nil
end

local function setup(event)
    local entity = event.entity
    if not (entity and entity.valid) then return end
    local arithmetic = entity.name == "arithmetic-combinator"
    if not arithmetic and entity.name ~= "decider-combinator" then return end
    local behavior = entity.get_or_create_control_behavior()
    local p = behavior.parameters
    if p then
        if arithmetic then
            if p.first_signal or p.second_signal or p.output_signal or
                (p.first_constant or 0) ~= 0 or (p.second_constant or 0) ~= 0 or
                (p.operation and p.operation ~= "*") then return end
        else
            if #(p.conditions or {}) > 1 or #(p.outputs or {}) > 1 or next(p.else_outputs or {}) then return end
            local c = (p.conditions or {})[1] or {}
            local o = (p.outputs or {})[1] or {}
            if c.first_signal or c.second_signal or o.signal or (c.constant or 0) ~= 0
                or (c.comparator and c.comparator ~= "<") then return end
        end
    end

    local function option(personal, default)
        if event.player_index then
            local entry = settings.get_player_settings(game.get_player(event.player_index))[personal]
            if entry then return entry.value end
        end
        return settings.startup[default].value
    end
    if arithmetic then
        local signal = signal_from_option(option("acs-arith-input-player", "acs-arith-input-default"))
        if not signal then return end
        local value = option("acs-arith-output-constant-player", "acs-arith-output-constant")
        behavior.parameters = {operation = "*", first_signal = signal,
            second_constant = tonumber(value) or 0, output_signal = signal}
    else
        local signal = signal_from_option(option("acs-decider-input-player", "acs-decider-input-default"))
        if not signal then return end
        local one = option("acs-decider-output-1-player", "acs-decider-output-1")
        behavior.parameters = {
            conditions = {{first_signal = signal, comparator = ">", constant = 0}},
            outputs = {{signal = signal, constant = 1, copy_count_from_input = not one}}
        }
    end
end

script.on_event({defines.events.on_built_entity, defines.events.on_robot_built_entity,
    defines.events.script_raised_built, defines.events.script_raised_revive,
    defines.events.on_space_platform_built_entity}, setup)
