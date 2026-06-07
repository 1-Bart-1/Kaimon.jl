const PREF_GATE_MIRROR_REPL = "gate_mirror_repl"

"""
    get_gate_mirror_repl_preference() -> Bool

Return whether gate evaluations should mirror command/result text in the host REPL.
"""
function get_gate_mirror_repl_preference()
    val = @load_preference(PREF_GATE_MIRROR_REPL, true)
    return val === true
end

"""
    set_gate_mirror_repl_preference!(enabled::Bool) -> Bool

Persist host-REPL mirroring preference in LocalPreferences.toml.
"""
function set_gate_mirror_repl_preference!(enabled::Bool)
    @set_preferences!(PREF_GATE_MIRROR_REPL => enabled)
    return enabled
end

const PREF_GATE_IDLE_REAP_SECONDS = "gate_idle_reap_seconds"

"""
    get_gate_idle_reap_seconds() -> Int

Return the idle timeout, in seconds, after which an inactive gate session is
shut down automatically. A session counts as idle when it has served no tool
calls or evaluations for this long; health-check pings do not reset the clock.
`0` (the default) disables automatic reaping.
"""
function get_gate_idle_reap_seconds()
    val = @load_preference(PREF_GATE_IDLE_REAP_SECONDS, 0)
    return val isa Integer ? max(0, Int(val)) : 0
end

"""
    set_gate_idle_reap_seconds!(seconds::Integer) -> Int

Persist the gate idle-reap timeout in LocalPreferences.toml. `0` disables it.
"""
function set_gate_idle_reap_seconds!(seconds::Integer)
    s = max(0, Int(seconds))
    @set_preferences!(PREF_GATE_IDLE_REAP_SECONDS => s)
    return s
end
