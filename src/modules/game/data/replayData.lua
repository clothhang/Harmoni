local replayData = Class:extend("replayData")

replayData.event = Class:extend("replayData.event")
function replayData.event:new()
    self.eventType = ""
    self.eventKey = ""
    self.eventTime = 0 -- song time in ms. not os timestamp.
end

function replayData:new()
    self.timestamp = os.time()
    self.version = 1
    self.replayData = {}
    self.scoreData = {}
    self.username = ""
    self.songName = ""
    self.diffName = ""
end

return replayData