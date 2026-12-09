local maniaComboAlert = Class:extend("maniComboAlert")


function maniaComboAlert:setupParticles()
    local image1 = love.graphics.newImage("images/particles/circle.png")
    image1:setFilter("linear", "linear")

    local ps = love.graphics.newParticleSystem(image1, 7)
ps:setColors(1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 0.5, 1, 1, 1, 0)
ps:setDirection(3.1415927410126)
ps:setEmissionArea("uniform", 1.5311908721924, 43.553874969482, 0, false)
ps:setEmissionRate(20)
ps:setEmitterLifetime(0)
ps:setInsertMode("top")
ps:setLinearAcceleration(26.998336791992, 31.897844314575, 26.998336791992, 26.998336791992)
ps:setLinearDamping(3.189784526825, 3.5033531188965)
ps:setOffset(50, 50)
ps:setParticleLifetime(1.7999999523163, 2.2000000476837)
ps:setRadialAcceleration(0, 0)
ps:setRelativeRotation(false)
ps:setRotation(0, 0)
ps:setSizes(0.37093079090118, 0.13053439557552)
ps:setSizeVariation(0.29073482751846)
ps:setSpeed(465.47378540039, 453.22500610352)
ps:setSpin(0, 0)
ps:setSpinVariation(0)
ps:setSpread(1.5857563018799)
ps:setTangentialAcceleration(0, 0)



    return ps
end



function maniaComboAlert:new(x,y,width,height,targetX,targetY,maxStretchCornerRadius,currentCombo)

    self.x, self.y, self.width, self.height, self.targetX, self.targetY, self.popWidth, self.maxStretchCornerRadius, self.currentCombo = x, y, width, height, targetX, targetY, popWidth or 140, maxStretchCornerRadius or 40, currentCombo or 0  -- no clue why i would ever want to set currentCombo with an arg but whatever 
    self.originalX, self.originalY = self.x, self.y
    

    self.font = SkinHandler:getFont("Combo Alert", 40)
    self.ps = self:setupParticles()


    self.strechRectangle = {
        x = self.x+self.width, 
        y = self.y,
        width  = 0,
        height = self.height,
        state = "stretching",
        popWidth = self.popWidth,
        popStarted = false
    }

                        
    self.upperRectangle = {
        x = self.x + self.width,
        y = self.y,
        width = 0,
        height = 0,

    }

    self.lowerRectangle = {
        x = self.x + self.width,
        y = self.y + self.height,
        width = 0,
        height = 0,
        
    }

end

function maniaComboAlert:update(dt)
    self.ps:update(dt)
    local sr = self.strechRectangle
        sr.x, sr.y = self.x + self.width/2, self.y - self.height/2
    if sr.state == "stretching" then
        -- all we gotta do is make the width equal to the gap between the edge of the box and the edge of the screen and move the X and Y to stay with the box's pos
        -- check if we are past the right edge of the screen yet
        if self.x+self.width/2 < baseScreenRatio.x then
            sr.width =  baseScreenRatio.x - (self.x+self.width/2)
        end

    elseif sr.state == "pop" then

    end

    -- we check if the strechRectangle width is larger than the pop width
    if sr.width > self.popWidth and not sr.popStarted then
        self:popSr()
    end



end

function maniaComboAlert:popSr()
    self.ps:start()
    self.ps:emit(7)
    self.strechRectangle.state = "pop"
    self.strechRectangle.popStarted = true
    Timer.tween(0.3, self.strechRectangle, {width = 0}, "in-out-quad", function() self.strechRectangle.width = 0 end)
end

function maniaComboAlert:doComboAlert(c, func)
    self.strechRectangle.popStarted = false
    self.strechRectangle.state = "stretching"
    self.x, self.y = self.originalX, self.originalY
    self.currentCombo = c
    local func = func 
    if self.alertTween then Timer.cancel(self.alertTween) end
    self.alertTween = Timer.tween(0.7, self, {x = self.targetX, y = self.targetY}, "out-back", 
    function()
        if (func and type(func) == "function") then func() end 

        Timer.after(0.6, function() self:fade() end)
    end)
end

function maniaComboAlert:fade()
    Timer.tween(0.45, self, {x = self.originalX, y = self.originalY}, "in-quad")
end

function maniaComboAlert:draw()

     love.graphics.setBlendMode("add")
    love.graphics.draw(self.ps, baseScreenRatio.x, self.y-20)
    love.graphics.setBlendMode("alpha")

        love.graphics.setFont(self.font)
    local sr = self.strechRectangle


  --  love.graphics.translate(-1000,0)
    love.graphics.line(baseScreenRatio.x, 0, baseScreenRatio.x, baseScreenRatio.y)
    love.graphics.setFont(self.font)

    -- first we just draw the regular rectangle
    love.graphics.setColor(1,1,1)
    local x,y,w,h = self.x, self.y, self.width + sr.width, self.height
    love.graphics.rectangle("fill", x-(w/2), y-(h/2), w, h, 12, 12, 10)

    --stretch rectange shit
    if sr.width > 12 then love.graphics.rectangle("fill", sr.x, sr.y, sr.width, sr.height, 12, 12, 10) end
    print(sr.x, sr.y, sr.width, sr.height,sr.state)


    -- tiny rectangle to patch the gap made by the main rectangle's corner radius 
   -- love.graphics.setColor(1,0,0)
    if not sr.popStarted then love.graphics.rectangle("fill", self.x+(self.width/2)+sr.width-12, self.y-self.height/2, 25, self.height) end
    

    love.graphics.setColor(1,1,1)
    

    love.graphics.stencil(function()
    -- upper rectangle stuff 
    local x,y,w,h,r = sr.x, sr.y-sr.width, sr.width, sr.width, math.min(sr.width/3,self.maxStretchCornerRadius)
    love.graphics.rectangle("fill", x,y,w,h,r)

    
    --lower rectangle 
    local x,y,w,h,r = sr.x, (sr.y+sr.height-sr.width)+sr.width, sr.width, sr.width, math.min(sr.width/3,self.maxStretchCornerRadius)
    love.graphics.rectangle("fill", x,y,w,h,r)
    end, "replace", 1)


    -- the uhhhhh sorta middle rectangle i guess
    love.graphics.setStencilTest("notequal", 1)

    local x,y,w,h = sr.x+(sr.width/2), sr.y-(sr.width/2), sr.width, ((sr.y+sr.height-sr.width)+sr.width + sr.width/2) - (sr.y-sr.width + sr.width/2)
    if not sr.popStarted then love.graphics.rectangle("fill", x,y,w,h) end


    -- text stufffffff 
    love.graphics.setColor(0,0,0)
    love.graphics.printf("Combo!\n"..tostring(self.currentCombo), self.x-self.width/2, self.y-40, self.width, "center")





    love.graphics.setColor(1,1,1)
   -- love.graphics.translate(1000,0)
end

return maniaComboAlert