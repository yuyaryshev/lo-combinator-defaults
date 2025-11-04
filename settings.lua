data:extend({
  -- STARTUP SETTINGS (defaults)
  {
    type = "string-setting",
    name = "acs-arith-input-default",
    setting_type = "startup",
    default_value = "Each",
    allowed_values = {"Keep empty", "Each", "Any", "Every"},
    order = "a"
  },
  {
    type = "string-setting",
    name = "acs-decider-input-default",
    setting_type = "startup",
    default_value = "Each",
    allowed_values = {"Keep empty", "Each", "Any", "Every"},
    order = "b"
  },
  {
    type = "string-setting",
    name = "acs-arith-output-constant",
    setting_type = "startup",
    default_value = "1",
    allowed_values = {"Keep 0", "-1", "1"},
    order = "c"
  },
  {
    type = "bool-setting",
    name = "acs-decider-output-1",
    setting_type = "startup",
    default_value = true,
    order = "d"
  },

  -- PER PLAYER SETTINGS (runtime)
  {
    type = "string-setting",
    name = "acs-arith-input-player",
    setting_type = "runtime-per-user",
    default_value = "Each",
    allowed_values = {"Keep empty", "Each", "Any", "Every"},
    order = "e"
  },
  {
    type = "string-setting",
    name = "acs-decider-input-player",
    setting_type = "runtime-per-user",
    default_value = "Each",
    allowed_values = {"Keep empty", "Each", "Any", "Every"},
    order = "f"
  },
  {
    type = "string-setting",
    name = "acs-arith-output-constant-player",
    setting_type = "runtime-per-user",
    default_value = "1",
    allowed_values = {"Keep 0", "-1", "1"},
    order = "g"
  },
  {
    type = "bool-setting",
    name = "acs-decider-output-1-player",
    setting_type = "runtime-per-user",
    default_value = true,
    order = "h"
  }
})
