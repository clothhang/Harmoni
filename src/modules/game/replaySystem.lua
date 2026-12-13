local replaySystem = {}

replaySystem.isActive = false
replaySystem.isRecording = false
replaySystem.currentReplay = nil
replaySystem.currentKeysData = {}
replaySystem.currentEventIndex = 1

local function encodeField(value)
    return (tostring(value or "")
        :gsub("%%", "%%25")
        :gsub("\t", "%%09")
        :gsub("\r", "%%0D")
        :gsub("\n", "%%0A"))
end

local function safePathSegment(value, fallback)
    local segment = tostring(value or "")
        :gsub('[<>:"/\\|%?%*%z\001-\031]', "_")
        :gsub("[%. ]+$", "")
        :gsub("^%s+", "")

    if segment == "" or segment == "." or segment == ".." then
        segment = fallback
    end

    local reservedName = segment:match("^([^%.]+)")
    if reservedName then
        reservedName = reservedName:upper()
        if reservedName == "CON" or reservedName == "PRN" or reservedName == "AUX"
            or reservedName == "NUL" or reservedName:match("^COM[1-9]$")
            or reservedName:match("^LPT[1-9]$") then
            segment = "_" .. segment
        end
    end

    return segment
end

local function createReplay(chart)
    local replay = ReplayData()
    replay.songName = chart.title
    replay.diffName = chart.difficultyName
    replay.username = (Steam and Steam.USERNAME) or "NA"
    replay.gamemode = "mania"
    return replay
end

function replaySystem:start(replay)
    self.currentReplay = replay
    self.currentEventIndex = 1
    self.currentKeysData = {}
    self.isRecording = false
    self.isActive = replay ~= nil
end

function replaySystem:stop()
    self.isActive = false
    self.isRecording = false
    self.currentReplay = nil
    self.currentEventIndex = 1
    self.currentKeysData = {}
end

function replaySystem:startRecording(chart)
    self:stop()
    self.currentReplay = createReplay(chart)
    self.isRecording = true
end

function replaySystem:applyMetadata(title, diffName)
    self.currentReplay.songName = title
    self.currentReplay.diffName = diffName
end

function replaySystem:recordInput(inputKey, eventType, musicTime)
    if not self.isRecording or not self.currentReplay then return end

    local event = ReplayData.event()
    event.eventTime = musicTime
    event.eventKey = inputKey
    event.eventType = eventType
    table.insert(self.currentReplay.replayData, event)
end

function replaySystem:finishRecording()
    if not self.isRecording or not self.currentReplay then return end

    local replay = self.currentReplay
    local lines = {
        "HRP1",
        table.concat({
            tostring(replay.timestamp),
            encodeField(replay.username),
            encodeField(replay.songName),
            encodeField(replay.diffName),
            encodeField(replay.gamemode)
        }, "\t")
    }

    local previousTime = 0
    for _, event in ipairs(replay.replayData) do
        local eventTime = math.floor(event.eventTime + 0.5)
        local eventCode = event.eventType == "KEY_PRESS" and "p"
            or event.eventType == "KEY_RELEASED" and "r"
        if eventCode then
            table.insert(lines, table.concat({
                tostring(eventTime - previousTime),
                tostring(event.eventKey),
                eventCode
            }, ","))
            previousTime = eventTime
        end
    end

    local created, createError = love.filesystem.createDirectory("Replays")
    if not created then
        error("Could not create replay directory: " .. tostring(createError))
    end

    local songName = safePathSegment(replay.songName, "unknown-song")
    local directory = "Replays/" .. songName
    created, createError = love.filesystem.createDirectory(directory)
    if not created then
        error("Could not create replay song directory: " .. tostring(createError))
    end

    local diffName = safePathSegment(replay.diffName, "unknown-difficulty")
    local basePath = directory .. "/" .. songName .. "-" .. diffName .. "-" .. tostring(replay.timestamp)
    local path = basePath .. ".hrp"
    local suffix = 1
    while love.filesystem.getInfo(path) do
        path = basePath .. "-" .. tostring(suffix) .. ".hrp"
        suffix = suffix + 1
    end

    local written, writeError = love.filesystem.write(path, table.concat(lines, "\n") .. "\n")
    if not written then
        error("Could not write replay file: " .. tostring(writeError))
    end

    self.lastSavedReplayPath = path
    self:stop()
    return path
end

function replaySystem:isInputPressed(inputBind)
    local keyData = self.currentKeysData[inputBind]
    return keyData and keyData.pressed or false
end

function replaySystem:isInputReleased(inputBind)
    local keyData = self.currentKeysData[inputBind]
    return keyData and keyData.released or false
end

function replaySystem:isInputDown(inputBind)
    local keyData = self.currentKeysData[inputBind]
    return keyData and keyData.down or false
end

function replaySystem:update(musicTime)
    if not self.isActive or not self.currentReplay then return end

    local replayData = self.currentReplay.replayData
    while self.currentEventIndex <= #replayData do
        local event = replayData[self.currentEventIndex]
        if musicTime < event.eventTime then break end

        self.currentEventIndex = self.currentEventIndex + 1
        local keyData = self.currentKeysData[event.eventKey] or {
            pressed = false,
            released = false,
            down = false
        }

        if event.eventType == "KEY_PRESS" then
            keyData.pressed = true
            keyData.down = true
        elseif event.eventType == "KEY_RELEASED" then
            keyData.released = true
            keyData.down = false
        end

        self.currentKeysData[event.eventKey] = keyData
    end
end

function replaySystem:resetInputs()
    for _, keyData in pairs(self.currentKeysData) do
        keyData.pressed = false
        keyData.released = false
    end
end

function replaySystem:createBotReplay(chart)
    local replay = createReplay(chart)

    local e = ReplayData.event

    for _, note in ipairs(chart.hitObjects) do
        local event = e()
        event.eventTime = note.startTime
        event.eventKey = note.lane
        event.eventType = "KEY_PRESS"
        table.insert(replay.replayData, event)
        if note.endTime and note.endTime > note.startTime then
            event = e()
            event.eventTime = note.endTime
            event.eventKey = note.lane
            event.eventType = "KEY_RELEASED"
            table.insert(replay.replayData, event)
        end
    end

    table.sort(replay.replayData, function(a, b)
        if a.eventTime == b.eventTime then
            return a.eventType == "KEY_RELEASED" and b.eventType ~= "KEY_RELEASED"
        end
        return a.eventTime < b.eventTime
    end)

    return replay
end

return replaySystem
