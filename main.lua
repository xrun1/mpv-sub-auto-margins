local opt = require("mp.options")

local config = {
    margin_percent = 20
}


local function get_sub_playresx_or_video()
    local extradata = mp.get_property("sub-ass-extradata")
    local ass_full = mp.get_property("sub-text/ass-full")  -- Fallback if needed

    local header_source = extradata or ass_full

    if header_source then
        local in_script_info = false
        for line in header_source:gmatch("[^\r\n]+") do
            if line:match("^%[Script Info%]") then
                in_script_info = true
            elseif line:match("^%[") then
                in_script_info = false
            elseif in_script_info then
                local resx = line:match("^PlayResX:%s*(%d+)")
                if resx then
                    return tonumber(resx)
                end
            end
        end

        -- Fallback search anywhere
        for line in header_source:gmatch("[^\r\n]+") do
            local resx = line:match("^PlayResX:%s*(%d+)")
            if resx then
                return tonumber(resx)
            end
        end
    end

    -- No PlayResX found or no ASS subtitles: return video width as effective resolution
    local video_params = mp.get_property_native("video-params")
    if video_params and video_params.w then
        return video_params.w
    end

    return nil  -- No video/subtitles at all
end


local function set_margins()
    local resx = get_sub_playresx_or_video()
    if not resx then return end

    local margin = math.floor(resx * (config.margin_percent / 100))
    mp.commandv("change-list", "sub-ass-style-overrides", "append", "MarginL=" .. margin)
    mp.commandv("change-list", "sub-ass-style-overrides", "append", "MarginR=" .. margin)
    print(mp.get_property("sub-ass-style-overrides"))

    mp.msg.info("Set subtitle MarginL/MarginR to " .. margin ..
                " (" .. config.margin_percent .. "% of effective PlayResX " ..
                "or video width: " .. resx .. ")")
end


opt.read_options(config, "sub-auto-margins", set_margins)
mp.observe_property("video-params", "native", set_margins)
