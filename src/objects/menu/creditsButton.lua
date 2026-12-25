local menuCredtisButton = Class:extend("menuCredtisButton")

function menuCredtisButton:new(parent, width, height, x, y, title, path)
    self.parent, self.width, self.height, self.x, self.y, self.title, self.path = parent, width, height, x, y, title, path

end

function menuCredtisButton:update(dt)
end

function menuCredtisButton:onClick()
    return {type = "credits", path = self.path}
end

function menuCredtisButton:draw()
    love.graphics.rectangle("fill", self.x, self.y, self.width, self.height)
end

return menuCredtisButton