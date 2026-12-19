local maniaPlayField = Class:extend("maniaPlayField")

local function tonumberOr(value, default)
    local number = tonumber(value)
    return number == number and number or default
end

local function sortedPoints(points)
    local result = {}
    for _, point in ipairs(points or {}) do
        table.insert(result, {
            startTime = tonumberOr(point.startTime or point.start_time, 0),
            multiplier = tonumberOr(point.multiplier, 0)
        })
    end
    table.sort(result, function(a, b)
        if a.startTime == b.startTime then return a.multiplier < b.multiplier end
        return a.startTime < b.startTime
    end)
    return result
end

function maniaPlayField:new(chart, parent)
    self.parent = parent
    self.chart = chart
    local laneHeight = Settings:getValue("Skin", "Mania", "Lane Height")
    if Settings:getValue("Gameplay", "Mania", "Scroll Direction") == "Down" then
        self.laneYOffset = baseScreenRatio.y - laneHeight
    else
        self.laneYOffset = laneHeight
    end
    self.lanes = {}
    self.svMarks = {}
    self.scrollSpeedFactors = chart.scrollSpeedFactors or chart.scroll_speed_factors or {}
    self.finished = false
    self.scrollGroupCache = {}
    self.currentTime = 0
    self.currentSVTimes = {}
    self.currentScrollFactors = {}
    self.endNoteTime = 0
    self.totalNotes = 0
    self.laneSpacing = 200
    self.offset = { x = 0, y = 0 }
    self.id = 1
    self.inputAllowed = true

    self.chart.scrollVelocities = sortedPoints(self.chart.scrollVelocities or {})
    self.scrollSpeedFactors = sortedPoints(self.scrollSpeedFactors)
    self.chart.scrollSpeedFactors = self.scrollSpeedFactors
    self:initSVMarks()

    local mode = tonumber(self.chart.meta.laneCount)

    for laneIndex = 1, mode do
        local hitObjects = {}

        for _, hitObj in ipairs(self.chart.hitObjects) do
            if laneIndex == hitObj.lane then
                table.insert(hitObjects, {
                    type = hitObj.type,
                    startTime = hitObj.startTime,
                    endTime = hitObj.endTime,
                    timingGroup = hitObj.timingGroup or hitObj.timing_group,
                    initialSVTime = self:getPositionFromTime(hitObj.startTime, hitObj.timingGroup or hitObj.timing_group),
                    initialSVEndTime = hitObj.endTime and self:getPositionFromTime(hitObj.endTime, hitObj.timingGroup or hitObj.timing_group) or nil
                })

                local noteEndTime = hitObj.startTime
                if hitObj.endTime and hitObj.endTime > noteEndTime then
                    noteEndTime = hitObj.endTime
                end
                if noteEndTime > self.endNoteTime then
                    self.endNoteTime = noteEndTime
                end
            end
        end

        table.insert(self.lanes, maniaLane(mode, laneIndex, self.laneSpacing, self.laneYOffset, hitObjects, self))
    end

    if self.endNoteTime == 0 then
        self.endNoteTime = self.parent.song:getDuration() * 1000
    end
end

function maniaPlayField:gameOver()
    for _, lane in ipairs(self.lanes) do
        lane:gameOver()
    end
end

function maniaPlayField:getScrollGroup(timingGroup)
    local id = tostring(timingGroup or "")
    if self.scrollGroupCache[id] then
        local cached = self.scrollGroupCache[id]
        return cached.initial, cached.velocities, cached.factors
    end

    local timingGroups = self.chart.timingGroups or self.chart.timing_groups or {}
    local group = timingGroups[id]
    local globalVelocities = sortedPoints(self.chart.scrollVelocities or {})
    local globalFactors = sortedPoints(self.scrollSpeedFactors)
    local velocities = {}
    local factors = {}
    if group then
        velocities = sortedPoints(globalVelocities)
        for _, point in ipairs(sortedPoints(group.velocities or group.sliderVelocities or group.slider_velocities or {})) do
            table.insert(velocities, point)
        end
        table.sort(velocities, function(a, b) return a.startTime < b.startTime end)
        factors = sortedPoints(globalFactors)
        for _, point in ipairs(sortedPoints(group.factors or group.scrollSpeedFactors or group.scroll_speed_factors or {})) do
            table.insert(factors, point)
        end
        table.sort(factors, function(a, b) return a.startTime < b.startTime end)
    else
        velocities = globalVelocities
        factors = globalFactors
    end

    local initial = tonumberOr(group and (group.initialSV or group.initial_sv), tonumberOr(self.chart.meta.initialSV or self.chart.initialSV or self.chart.initial_sv, 1))
    local cached = {initial = initial, velocities = velocities, factors = factors}
    self.scrollGroupCache[id] = cached
    return initial, velocities, factors
end

function maniaPlayField:getPositionMarkers(initial, velocities)
    local markers = {}
    if #velocities > 0 then
        markers[1] = velocities[1].startTime * initial
        for i = 2, #velocities do
            markers[i] = markers[i - 1] +
                (velocities[i].startTime - velocities[i - 1].startTime) *
                velocities[i - 1].multiplier
        end
    end
    return markers
end

function maniaPlayField:initSVMarks()
    local ids = {[""] = true}
    local timingGroups = self.chart.timingGroups or self.chart.timing_groups or {}
    for id, _ in pairs(timingGroups) do ids[tostring(id)] = true end
    for id, _ in pairs(ids) do
        local initial, velocities = self:getScrollGroup(id)
        local cached = self.scrollGroupCache[id]
        if cached then cached.markers = self:getPositionMarkers(initial, velocities) end
    end
end

function maniaPlayField:getPositionFromTime(time, timingGroup)
    local initial, velocities = self:getScrollGroup(timingGroup)
    if #velocities == 0 then return time * initial end

    local low, high = 1, #velocities
    local index = 0
    while low <= high do
        local mid = math.floor((low + high) / 2)
        if velocities[mid].startTime <= time then
            index = mid
            low = mid + 1
        else
            high = mid - 1
        end
    end
    if index == 0 then return time * initial end

    local cached = self.scrollGroupCache[tostring(timingGroup or "")]
    local markers = cached and cached.markers
    if not markers then
        markers = self:getPositionMarkers(initial, velocities)
        if cached then cached.markers = markers end
    end
    local previous = velocities[index]
    return (markers[index] or 0) + (time - previous.startTime) * previous.multiplier
end

function maniaPlayField:getScrollSpeedFactorFromTime(time, timingGroup)
    local _, _, factors = self:getScrollGroup(timingGroup)
    if #factors == 0 then return 1 end

    local low, high = 1, #factors
    local index = 0
    while low <= high do
        local mid = math.floor((low + high) / 2)
        if factors[mid].startTime <= time then
            index = mid
            low = mid + 1
        else
            high = mid - 1
        end
    end
    if index == 0 then return 1 end

    local factor = factors[index]
    local nextFactor = factors[index + 1]
    local multiplier = tonumberOr(factor.multiplier, 1)
    if not nextFactor then return multiplier end
    if nextFactor.startTime <= factor.startTime then return multiplier end
    local amount = math.max(0, math.min(1, (time - factor.startTime) / (nextFactor.startTime - factor.startTime)))
    return multiplier + (tonumberOr(nextFactor.multiplier, multiplier) - multiplier) * amount
end

function maniaPlayField:update(dt)
    local ids = {[""] = true}
    local timingGroups = self.chart.timingGroups or self.chart.timing_groups or {}
    for id, _ in pairs(timingGroups) do ids[tostring(id)] = true end
    for id, _ in pairs(ids) do
        self.currentSVTimes[id] = self:getPositionFromTime(MusicTime, id)
        self.currentScrollFactors[id] = self:getScrollSpeedFactorFromTime(MusicTime, id)
    end

    self.currentTime = self.currentSVTimes[""] or self:getPositionFromTime(MusicTime)
    self.currentScrollFactor = self.currentScrollFactors[""] or 1

    self.totalNotes = 0
    self.finished = true
    for _, lane in ipairs(self.lanes) do
        lane:update(dt, self.currentTime)
        if not lane.empty then self.finished = false end
        self.totalNotes = self.totalNotes + #lane.notes
        if not lane.empty then self.finished = false end
    end

  --  if MusicTime > self.endNoteTime then
   --     self.finished = true
   -- end
end

function maniaPlayField:draw()
    love.graphics.push()
    love.graphics.translate(self.offset.x, self.offset.y)
    for _, lane in ipairs(self.lanes) do
        lane:draw()
    end
    love.graphics.pop()
end

return maniaPlayField
