-- rime.lua
function conlang_filter(input, env)
    local whitelist = {
        ["aminoac"] = true,
        ["hakimi"] = true,
        ["feshe"] = true
    }
    local aliases = {
        ["aminuosi"] = "aminoac"
    }
    -- 自定义国旗触发词（U+E000 的 UTF-8 字节序列为 \238\128\128）
    local flag_triggers = {
        ["amflag"]   = { glyph = "\238\128\128", comment = "阿米诺斯国旗", top = true },
        ["amgq"]     = { glyph = "\238\128\128", comment = "阿米诺斯国旗", top = true },
        ["guoqi"]    = { glyph = "\238\128\128", comment = "阿米诺斯国旗", top = false },
        ["aminuosi"] = { glyph = "\238\128\128", comment = "阿米诺斯国旗", top = false },
        ["aminoac"]  = { glyph = "\238\128\128", comment = "阿米诺斯国旗", top = false },
    }

    local raw_input = env.engine.context.input
    if raw_input == nil or raw_input == "" then
        for cand in input:iter() do yield(cand) end
        return
    end

    local raw_lower = string.lower(string.gsub(raw_input, "['‘]", ""))
    local normalized_input = string.gsub(raw_input, "‘", "'")
    local segments = {}
    for segment in string.gmatch(normalized_input, "[^']+") do
        segment = string.lower(segment)
        local alias = aliases[segment]
        segments[#segments + 1] = alias or segment
    end

    local clean_input = table.concat(segments)
    local flag_entry = flag_triggers[raw_lower] or flag_triggers[clean_input]

    local candidates = {}
    for cand in input:iter() do
        candidates[#candidates + 1] = cand
    end

    if #candidates == 0 then
        if flag_entry then
            yield(Candidate("flag", 0, #raw_input, flag_entry.glyph, flag_entry.comment))
        end
        return
    end

    local first_cand = candidates[1]
    local flag_cand = nil
    if flag_entry then
        local span_start = first_cand.start or 0
        local span_end = #raw_input
        if span_end < first_cand._end then
            span_end = first_cand._end
        end
        flag_cand = Candidate("flag", span_start, span_end, flag_entry.glyph, flag_entry.comment)
    end

    if flag_cand and flag_entry.top then
        yield(flag_cand)
    end

    yield(first_cand)
    local transformed_segments = {}
    for index, segment in ipairs(segments) do
        if whitelist[segment] then
            segment = string.reverse(segment)
            segment = string.sub(segment, 1, -2) .. string.upper(string.sub(segment, -1))
        elseif index == #segments and #segment > 0 then
            segment = string.sub(segment, 1, -2) .. string.upper(string.sub(segment, -1))
        end
        transformed_segments[index] = "\226\128\174" .. segment .. "\226\128\172"
    end
    local final_str = table.concat(transformed_segments, " ")
    yield(Candidate("conlang", first_cand.start, first_cand._end, final_str, first_cand.text))

    if flag_cand and not flag_entry.top then
        yield(flag_cand)
    end

    for index = 2, #candidates do
        yield(candidates[index])
    end
end