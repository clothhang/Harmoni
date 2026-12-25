local beat = {}

beat.ROWS_PER_BEAT = 48
beat.BEATS_PER_MEASURE = 4

beat.QUANT_TYPE = {
    NOTE_4TH = 0,
	NOTE_8TH = 1,
	NOTE_12TH = 2,
	NOTE_16TH = 3,
	NOTE_24TH = 4,
	NOTE_32ND = 5,
	NOTE_48TH = 6,
	NOTE_64TH = 7,
	NOTE_192ND = 8
}

local function round(x) return math.floor(x + 0.5) end

local ROWS_PER_MEASURE = beat.ROWS_PER_BEAT * beat.BEATS_PER_MEASURE

function beat.fromMS(ms, bpmChanges)
    if bpmChanges == nil or #bpmChanges == 0 then return 0 end
    -- takes all previous bpm changes into account and returns the beat position of the given time in milliseconds
    local bpm = bpmChanges[1].bpm

    local beatPosition = 0
    local lastChangeTime = 0

    for i, change in ipairs(bpmChanges) do
        if ms >= change.startTime then
            local timeSinceLastChange = change.startTime - lastChangeTime
            local beatsSinceLastChange = (timeSinceLastChange / 1000) * (bpm / 60)
            beatPosition = beatPosition + beatsSinceLastChange

            bpm = change.bpm
            lastChangeTime = change.startTime
        else
            break
        end
    end

    local timeSinceLastChange = ms - lastChangeTime
    local beatsSinceLastChange = (timeSinceLastChange / 1000) * (bpm / 60)
    beatPosition = beatPosition + beatsSinceLastChange

    return beatPosition
end

function beat.quantTypeToName(t)
    if t == beat.QUANT_TYPE.NOTE_4TH then
        return "4th"
    elseif t == beat.QUANT_TYPE.NOTE_8TH then
        return "8th"
    elseif t == beat.QUANT_TYPE.NOTE_12TH then
        return "12th"
    elseif t == beat.QUANT_TYPE.NOTE_16TH then
        return "16th"
    elseif t == beat.QUANT_TYPE.NOTE_24TH then
        return "24th"
    elseif t == beat.QUANT_TYPE.NOTE_32ND then
        return "32nd"
    elseif t == beat.QUANT_TYPE.NOTE_48TH then
        return "48th"
    elseif t == beat.QUANT_TYPE.NOTE_64TH then
        return "64th"
    elseif t == beat.QUANT_TYPE.NOTE_192ND then
        return "192nd"
    end
end

function beat.getNoteQuant(b)
  
    local row = round(b * 48)
  --[[
    print(
        b, b*48, row,
        row % (ROWS_PER_MEASURE / 4), row % (ROWS_PER_MEASURE / 8), row % (ROWS_PER_MEASURE / 12), row % (ROWS_PER_MEASURE / 16), row % (ROWS_PER_MEASURE / 24), row % (ROWS_PER_MEASURE / 32), row % (ROWS_PER_MEASURE / 48), row % (ROWS_PER_MEASURE / 64),
        row % (ROWS_PER_MEASURE / 192)
    )
    --]]
    local quantizations = {
        { beat.QUANT_TYPE.NOTE_4TH, row % (ROWS_PER_MEASURE / 4) },
        { beat.QUANT_TYPE.NOTE_8TH, row % (ROWS_PER_MEASURE / 8) },
        { beat.QUANT_TYPE.NOTE_12TH, row % (ROWS_PER_MEASURE / 12) },
        { beat.QUANT_TYPE.NOTE_16TH, row % (ROWS_PER_MEASURE / 16) },
        { beat.QUANT_TYPE.NOTE_24TH, row % (ROWS_PER_MEASURE / 24) },
        { beat.QUANT_TYPE.NOTE_32ND, row % (ROWS_PER_MEASURE / 32) },
        { beat.QUANT_TYPE.NOTE_48TH, row % (ROWS_PER_MEASURE / 48) },
        { beat.QUANT_TYPE.NOTE_64TH, row % (ROWS_PER_MEASURE / 64) },
        { beat.QUANT_TYPE.NOTE_192ND, 0 },
    }

    for _, quantization in ipairs(quantizations) do
        if quantization[2] == 0 then
            return quantization[1]
        end
    end

    return beat.QUANT_TYPE.NOTE_192ND
end

function beat.getNoteQuantFromMS(ms, bpmChanges)
    return beat.getNoteQuant(beat.fromMS(ms, bpmChanges))
end

return beat