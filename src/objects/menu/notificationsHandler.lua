local notificationsHandler = Class:extend("notificationsHandler")

function notificationsHandler:new()
    self.notifications = {}
    self.notificationHeight = 50
    self.notificationWidth = 250
    self.showAmount = 10
end

function notificationsHandler:addNotification(text, type, image)
    if not self.notifications then return end
    local n = notification(7, 7, self.notificationWidth, self.notificationHeight, text, type, image)
    if n then
        table.insert(self.notifications,1, n)
    end
end

local speed = 20
function notificationsHandler:update(dt)
    local ignoreAmt = 0
    local shownCount = 0
    local remove = {}

    for _, Notification in ipairs(self.notifications) do
        if Notification.shown then
            shownCount = shownCount + 1
        end
    end

    for i, Notification in ipairs(self.notifications) do
        if not Notification.shown then
            ignoreAmt = ignoreAmt + 1
            if shownCount < self.showAmount then
                Notification.shown = true
                shownCount = shownCount + 1
            end
        else
            Notification.targetY = 7 + ((i - 1) - ignoreAmt) * (self.notificationHeight + 5)
            Notification.targetX = -self.notificationWidth

            local amount = math.min(speed * dt, 1)
            Notification.y = Notification.y + (Notification.targetY - Notification.y) * amount
            Notification:update(dt)

            if Notification.timer <= 0 then
                Notification.x = Notification.x + (Notification.targetX - Notification.x) * amount
                if math.abs(Notification.x - Notification.targetX) < 0.5 then
                    Notification.x = Notification.targetX
                    remove[#remove + 1] = i
                end
            end
        end
    end

    for i = #remove, 1, -1 do
        table.remove(self.notifications, remove[i])
    end
end
function notificationsHandler:draw()
    for _, Notification in ipairs(self.notifications) do
        if not Notification.shown then goto continue end
        Notification:draw()
        ::continue::
    end
end

return notificationsHandler