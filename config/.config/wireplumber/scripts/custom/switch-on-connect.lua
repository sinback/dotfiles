-- Make each newly connected output the default sink, like PulseAudio's
-- module-switch-on-connect.
--
-- Setting default.configured.audio.sink is the same thing as picking an
-- output by hand, so WirePlumber's own default-nodes logic does the rest:
-- it records the choice in its history, moves streams that follow the
-- default, and when the device goes away, falls back to the one chosen
-- before it.

lutils = require ("linking-utils")
cutils = require ("common-utils")
log = Log.open_topic ("s-custom-switch-on-connect")

-- Every sink that already exists is "added" when WirePlumber starts; only
-- react to ones that show up after that.
local STARTUP_GRACE_MS = 3000
local ready = false
Core.timeout_add (STARTUP_GRACE_MS, function ()
  ready = true
  return false
end)

SimpleEventHook {
  name = "custom/switch-on-connect",
  interests = {
    EventInterest {
      Constraint { "event.type", "=", "session-item-added" },
      Constraint { "event.session-item.interface", "=", "linkable" },
      Constraint { "media.class", "=", "Audio/Sink" },
    },
  },
  execute = function (event)
    if not ready then
      return
    end

    local props = event:get_subject ().properties
    local name = props ["node.name"]

    -- Only real hardware; skip virtual sinks (loopbacks, filters, combines).
    if not props ["device.id"] then
      return
    end

    -- Skip sinks whose output has nothing attached (e.g. an HDMI port with
    -- no display), in case a card ever exposes those again.
    if not lutils.haveAvailableRoutes (props) then
      log:info ("ignoring " .. name .. ": no available output")
      return
    end

    local metadata = cutils.get_default_metadata_object ()
    if not metadata then
      return
    end

    log:notice ("new output connected, making it the default: " .. name)
    metadata:set (0, "default.configured.audio.sink", "Spa:String:JSON",
        Json.Object { ["name"] = name }:to_string ())
  end
}:register ()
