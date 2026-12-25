local creditsWindow = Class:extend("creditsWindow")

function creditsWindow:new(data, path)
    self.path = path
    self.data = data
    -- size and shape stuff is gonna be hardcoded for this object
    self.x, self.y = 434, 211
    self.width, self.height = 1686, 984
    self.coolFuckingRectangle = coolFuckingRectangle(self.x,self.y,self.width,self.height,25,70,{1,1,1,1},{31/255,32/255,34/255,1})
    self.largeFont = SkinHandler:getFont("Menu", 45)
    self.smallFont = SkinHandler:getFont("Menu", 30)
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
    self.close = {x = 2038, y = 212, width = 70, height = 70}

    self.creditsList = {}
    self.streamingList = {}

    self.creditsButtonHeight = 134
    self.creditsButtonWidth = 850
    self.creditsdButtonSpacing = 13 --
    self.creditsButtonX = 472
    self.creditsButtonY = 324

    self.streamingX = 903
    self.streamingY = 1076
    self.streamingSpacing = 19
    self.streamingWidth = 80
    self.streamingHeight = 80

    self.albumArtImage = love.graphics.newImage(self.path .. self.data.songInfo.albumArt)

    self.siteLogos = {
        ["youtube"] = love.graphics.newImage("images/menu/Youtube.png"),
        ["twitter"] = love.graphics.newImage("images/menu/X.png"),
        ["bluesky"] = love.graphics.newImage("images/menu/Bluesky.png"),
        ["discord"] = love.graphics.newImage("images/menu/Discord.png"),  -- this one is gonna be unused for sure cuz WHO wants their discord added to game credits
        ["github"] = love.graphics.newImage("images/menu/Github.png")  -- this one is only really gonna be used for songs with scripts
    }
    for i, Credit in ipairs(self.data.credits) do
        local x,y,width,height = self.creditsButtonX, self.creditsButtonY + (self.creditsButtonHeight+self.creditsdButtonSpacing)*(i-1), self.creditsButtonWidth, self.creditsButtonHeight
        table.insert(self.creditsList, {x = x, y = y, width = width, height = height, 
        name = Credit.name, role = Credit.role, --
        pfp = love.graphics.newImage(self.path .. Credit.pfp), 
        squiggleCircle = UISquigleCircle("fill", x+height/2, y+height/2, (height-12)/2+8, 2, 6, 5, {1,1,1})
        })
    end

    for i, Credit in ipairs(self.creditsList) do
        Credit.squiggleCircle.rotation = love.math.random(1,360)  -- no fucking clue why this seems to do nothing ....
    end


    for s, Streaming in ipairs(self.data.songInfo.streaming) do
        local logoImg
        local link
        for l, Logo in ipairs(self.siteLogos) do
            logoImg = Logo
            link = Streaming
        end
        local x, y, width, height, img, link = (self.streamingX+self.streamingSpacing)*(i-1), self.streamingY, self.streamingWidth, self.streamingHeight, logoImg, link
        table.insert(self.streamingList, {x = x, y = y, width = width, height = height, image = img, link = link})
    end
end

function creditsWindow:update(dt)
    for i, Credit in ipairs(self.creditsList) do
        Credit.squiggleCircle.rotation = Credit.squiggleCircle.rotation+50*dt
    end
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
    love.graphics.rectangle("fill",o.x,o.y,o.width,o.height, 7, 7)

    -- strreaming on 
    o = self.streamingOn
    love.graphics.rectangle("fill",o.x,o.y,o.width,o.height-5, 7, 7)
    love.graphics.setColor(1,1,1)
    love.graphics.printf(LocaleHandler:getText("UI", "Streaming On"), o.x, o.y+13, o.width, "center")
    love.graphics.setColor(31/255,32/255,34/255,1)

    -- album art
    o = self.albumArt
    love.graphics.rectangle("fill",o.x-5,o.y-5,o.width+10,o.height+10, 7, 7)
    love.graphics.stencil(function() love.graphics.rectangle("fill",o.x,o.y,o.width,o.height, 7, 7) end)
    love.graphics.setColor(1,1,1)
    if self.albumArtImage then love.graphics.draw(self.albumArtImage, o.x, o.y, nil, o.width/self.albumArtImage:getWidth(), o.height/self.albumArtImage:getHeight()) end

    -- close button
    o = self.close
    love.graphics.setColor(rgb({237,102,92}))
    love.graphics.rectangle("fill",o.x,o.y,o.width,o.height, 7, 7)

    love.graphics.setStencilTest()

    for i, C in ipairs(self.creditsList) do
        love.graphics.setColor(31/255,32/255,34/255,1)
        love.graphics.rectangle("fill",C.x+54, C.y, C.width-54, C.height, 7, 7)
        love.graphics.setFont(self.largeFont)
        love.graphics.setColor(1,1,1)
        love.graphics.printf(C.name, C.x + C.height+10, C.y + 10, C.width, "left")
        love.graphics.setFont(self.smallFont)
        love.graphics.printf(C.role, C.x + C.height+10, C.y + 80, C.width, "left")
        love.graphics.stencil(function() C.squiggleCircle:draw() end, "replace", 1)
        love.graphics.setStencilTest("equal", 1)
        local pfpSizeIncrease = 0.1
        love.graphics.draw(C.pfp, C.x+(C.height/2), C.y+(C.height/2), nil, ((C.height)/C.pfp:getWidth())+pfpSizeIncrease, (C.height)/C.pfp:getHeight()+pfpSizeIncrease, C.pfp:getWidth()/2, C.pfp:getHeight()/2)
        love.graphics.setStencilTest()
        love.graphics.setColor(31/255,32/255,34/255,1)
    end
    love.graphics.setColor(1,1,1)

    love.graphics.pop()
end

return creditsWindow