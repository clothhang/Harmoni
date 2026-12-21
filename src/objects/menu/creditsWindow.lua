local creditsWindow = Class:extend("creditsWindow")

function creditsWindow:new()
    -- size and shape stuff is gonna be hardcoded for this object
    self.x, self.y = 434, 211
    self.width, self.height = 1686, 984
    self.coolFuckingRectangle = coolFuckingRectangle(self.x,self.y,self.width,self.height,25,70,{1,1,1,1},{31/255,32/255,34/255,1})

    self.titlebar = {x = 434, y = 211, width = 1686, height = 72}
    self.seperator = {
        {func = function() love.graphics.line(1364, 305, 1364, 1174) end},
        {func = function() love.graphics.line(1365, 642, 2099, 642) end},
        {func = function() love.graphics.line(453, 1034, 1362, 1034) end},
        {func = function() love.graphics.line(861, 1057, 861, 1174) end},
    }
    self.largePFP = {x = 1406, y = 324, width = 193, height = 193}
    self.albumArt = {x = 1526, y = 703, width = 435, height = 435}
    self.streamingOn = {x = 472, y = 1076, width = 339, height = 82}
    self.close = {x = 2044, y = 212, width = 70, height = 70}
end

function creditsWindow:update(dt)
end

function creditsWindow:draw()
    love.graphics.push()
    -- set the stencil
    love.graphics.stencil(function()
        love.graphics.rectangle("fill",self.x,self.y,self.width,self.height,25)
    end, "replace", 1)
    love.graphics.setStencilTest("equal",1)

    -- first we draw the cool fucking rectangle. its really cool so we draw it first 
    self.coolFuckingRectangle:draw()

    love.graphics.setColor(31/255,32/255,34/255,1)
    --then we draw the seperators
    for i, Sep in ipairs(self.seperator) do
        Sep:func()
    end

    local o
    -- now the window title bar
    o = self.titlebar
    love.graphics.rectangle("fill",o.x,o.y,o.width,o.height)

    -- large pfp
    o = self.largePFP
    love.graphics.rectangle("fill",o.x,o.y,o.width,o.height)

    -- strreaming on 
    o = self.streamingOn
    love.graphics.rectangle("fill",o.x,o.y,o.width,o.height)

    -- album art
    o = self.albumArt
    love.graphics.rectangle("fill",o.x,o.y,o.width,o.height)

    -- close button
    o = self.close
    love.graphics.setColor(rgb({237,102,92}))
    love.graphics.rectangle("fill",o.x,o.y,o.width,o.height)

    love.graphics.setColor(1,1,1)
    love.graphics.setStencilTest()
    love.graphics.pop()
end

return creditsWindow