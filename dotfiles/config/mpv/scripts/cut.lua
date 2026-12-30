local mp = require 'mp'
require('string')
require('math')
require('os')

local state = 0;
local timestamps = {}

local function format_stamp(t)
    return string.format("%s:%s:%s", t[1], t[2], t[3])
end

local function cut(ts1, ts2)
    local title = string.gsub(mp.get_property("media-title"), " ", "_")
    local path = string.gsub(mp.get_property("path"), " ", "\\ ")
    local ext = string.match(path, "%.([^%.]+)$")
    print(path)
    local output = "$HOME/Vidéos/mpv_cut/'" .. title .. ts1 .. "-" .. ts2 .. "." .. ext .. "'"
    os.execute("ffmpeg -i " .. path .. " -ss " .. ts1 .. " -to " .. ts2 .. " -map 0 -c:v copy -c:a copy " .. output)
    mp.osd_message("Cut to: " .. output, 2)
    mp.msg.info("Cut to: " .. output)
end

local function get_timestamp(ts)
    local dot = string.find(ts, ".", 1, true)
    local sec = tonumber(string.sub(ts, 0, dot))
    if sec == nil then
        print("fuuuuuuuuuuuu")
        return
    end
    local hours = math.floor(sec / 3600)
    local hrest = math.fmod(sec, 3600)
    local minutes = math.floor(hrest / 60)
    local seconds = math.fmod(hrest, 60)
    return (
        {
            hours,
            minutes,
            seconds
        }
    )
end

local function stamp()
    timestamps[state] = format_stamp(get_timestamp(mp.get_property_number("playback-time/full")))
    print(state .. " : " .. timestamps[state])
    if state >= 1 then
        state = 0
        cut(timestamps[0], timestamps[1])
        return
    end
    state = state + 1
end


mp.add_key_binding("n", "cut", stamp)
