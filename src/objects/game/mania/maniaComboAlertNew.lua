local maniaComboAlert = Class:extend("maniComboAlert")

function maniaComboAlert:new(x,y,width,height,targetX,targetY,currentCombo)

    self.x, self.y, self.width, self.height, self.targetX, self.targetY, self.popWidth, self.currentCombo = x, y, width, height, targetX, targetY, popWidth or 400, currentCombo or 0  -- no clue why i would ever want to set currentCombo with an arg but whatever 
    self:doComboAlert(200)

        self.font = SkinHandler:getFont("Combo Alert", SkinHandler:getParam("Combo Alert Font Size"))


    self.strechRectangle = {x = self.x+self.width, 
                            y = self.y,
                            width  = 0,
                            height = self.height,
                            state = "stretching",
                            popWidth = self.popWidth,
                            popStarted = false
                        }
end

function maniaComboAlert:update()
    local sr = self.strechRectangle
    if sr.state == "stretching" then
        -- all we gotta do is make the width equal to the gap between the edge of the box and the edge of the screen and move the X and Y to stay with the box's pos
        sr.width = baseScreenRatio.x - (self.x-self.width)
        sr.x,sr.y = self.x+(self.width/2), self.y+(self.height/2)
    elseif sr.state == "pop" then
        if not sr.popStarted then self:popSr() end
    end

    -- if we are beyond the set popGap from the edghe then we set the stretch thingy to the pop state
    if (sr.width > sr.popWidth) and  (sr.state ~= "pop") then sr.state = "pop" end
   print((sr.width > sr.popWidth), (sr.state ~= "pop"), (sr.width > sr.popWidth) and  (sr.state ~= "pop"))

end

function maniaComboAlert:popSr()
    self.strechRectangle.popStarted = true
    Timer.tween(1, self.strechRectangle, {width = 0}, "in-quad") -- no need to worry about cancelling it since it only on one frame
end

function maniaComboAlert:doComboAlert(c, func)
    self.currentCombo = c
    local func = function() self:doComboAlert(200) end --func 
    if self.alertTween then Timer.cancel(self.alertTween) end
    self.alertTween = Timer.tween(5, self, {x = self.targetX, y = self.targetY}, "linear", function() if (func and type(func) == "function") then func() end end)
end

function maniaComboAlert:draw()
        love.graphics.setFont(self.font)

    -- first we just draw the regular rectangle
    love.graphics.setColor(1,1,1)
    local x,y,w,h = self.x, self.y, self.width, self.height
    love.graphics.rectangle("fill", x-(w/2), y-(h/2), w, h)

    --stretch rectange shit
    local sr = self.strechRectangle
    love.graphics.setColor(1,0,0)
    love.graphics.rectangle("fill", sr.x, sr.y, sr.width, sr.height)
    print(sr.x, sr.y, sr.width, sr.height,sr.state)


        love.graphics.setColor(1,1,1)



end

return maniaComboAlert