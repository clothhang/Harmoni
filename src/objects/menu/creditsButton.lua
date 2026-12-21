local menuCredtisButton = Class:extend("menuCredtisButton")

function menuCredtisButton:new(parent, width, height, x, y, title)
    self.parent, self.width, self.height, self.x, self.y, self.title = parent, width, height, x, y, title
        print(self.height)

end

function menuCredtisButton:update(dt)
end

function menuCredtisButton:onClick()
    print(self.height)
    return {type = "credits"}

end

function menuCredtisButton:draw()
    love.graphics.rectangle("fill", self.x, self.y, self.width, self.height)
end

return menuCredtisButton