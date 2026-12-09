local resultsCircle = Class:extend("resultsCircle")

local function remap(value, oldMin, oldMax, newMin, newMax)
    return (value - oldMin) / (oldMax - oldMin) * (newMax - newMin) + newMin
end

function resultsCircle:setupSparkles()    -- thank you hot particles ur the goat 
                                            --https://love2d.org/forums/viewtopic.php?t=88860
    local image1 = love.graphics.newImage("images/particles/star.png")
    image1:setFilter("linear", "linear")

    local ps = love.graphics.newParticleSystem(image1, 15)
    ps:setColors(1, 0.890625, 0, 0, 0, 1, 0.859375, 1, 0.5234375, 0, 1, 1, 1, 0, 0.984375, 0)
    ps:setDirection(-1.5707963705063)
    ps:setEmissionArea("ellipse", 400, 400, 0, false)
    ps:setEmissionRate(18.494899749756)
    ps:setEmitterLifetime(-1)
    ps:setInsertMode("top")
    ps:setLinearAcceleration(-138.00521850586, 0, 0, -751.36175537109)
    ps:setLinearDamping(0, 0)
    ps:setOffset(16, 16)
    ps:setParticleLifetime(0.62307155132294, 0.76153188943863)
    ps:setRadialAcceleration(166.96928405762, 412.31188964844)
    ps:setRelativeRotation(false)
    ps:setRotation(0, 0)
    ps:setSizes(1.4146923065186, 1.096515750885, 0.5902546882629)
    ps:setSizeVariation(1)
    ps:setSpeed(39.867832183838, 28.544424057007)
    ps:setSpin(-0.17934989929199, 0.65366369485855)
    ps:setSpinVariation(1)
    ps:setSpread(6.2831854820251)
    ps:setTangentialAcceleration(3.4075362682343, 0)

    return ps
end

function resultsCircle:setupGoldShit()   -- no way gold shit like from umamausemsama or whatevr its called 
    local image1 = love.graphics.newImage("images/particles/lightDot.png")
    image1:setFilter("linear", "linear")

    local ps = love.graphics.newParticleSystem(image1, 47)
    ps:setColors(1, 0, 0, 0, 1, 0.5859375, 0, 0.66015625, 1, 1, 1, 0.50390625, 1, 0.8203125, 0, 1, 0.875, 1, 0, 1, 0.875, 1, 0, 0)
    ps:setDirection(-1.5707963705063)
    ps:setEmissionArea("ellipse", 400, 400, 0, false)
    ps:setEmissionRate(80)
    ps:setEmitterLifetime(-1)
    ps:setInsertMode("top")
    ps:setLinearAcceleration(-99.439125061035, -99.439125061035, 99.439125061035, 99.439125061035)
    ps:setLinearDamping(1.9606201648712, -0.51036554574966)
    ps:setOffset(90, 90)
    ps:setParticleLifetime(0.44999998807907, 0.55000001192093)
    ps:setRadialAcceleration(133.1333770752, -133.1333770752)
    ps:setRelativeRotation(false)
    ps:setRotation(5.7395401000977, 0)
    ps:setSizes(0.26076717078686)
    ps:setSizeVariation(0)
    ps:setSpeed(0.082181096076965, -2.0545275211334)
    ps:setSpin(0, 0)
    ps:setSpinVariation(0)
    ps:setSpread(0)
    ps:setTangentialAcceleration(80.537475585938, -80.537475585938)

    return ps
end

function resultsCircle:setupLeftConfetti()
    local image1 = love.graphics.newImage("images/particles/light.png")
    image1:setFilter("linear", "linear")

    local ps = love.graphics.newParticleSystem(image1, 48)
    ps:setColors(1, 0.890625, 0, 0, 0, 1, 0.859375, 1, 0.5234375, 0, 1, 1, 1, 0, 0.984375, 1)
    ps:setDirection(-1.0516501665115)
    ps:setEmissionArea("uniform", 0, baseScreenRatio.y, 0, false)
    ps:setEmissionRate(200.357177734375)
    ps:setEmitterLifetime(0.56413877010345)
    ps:setInsertMode("top")
    ps:setLinearAcceleration(0.45932897925377, 520.62384033203, 0.051036551594734, 541.44677734375)
    ps:setLinearDamping(0.31050637364388, 0.31050637364388)
    ps:setOffset(75, 75)
    ps:setParticleLifetime(4.0770449638367, 4.1288161277771)
    ps:setRadialAcceleration(0, 0)
    ps:setRelativeRotation(false)
    ps:setRotation(-3.1415927410126, 0)
    ps:setSizes(0.76988649368286, 0.53716236352921)
    ps:setSizeVariation(0.76677316427231)
    ps:setSpeed(729.23065185547, 744.74578857422)
    ps:setSpin(1.6669819355011, -2.303195476532)
    ps:setSpinVariation(0.65814697742462)
    ps:setSpread(0.53855872154236)
    ps:setTangentialAcceleration(0, 0)

    return ps
end


function resultsCircle:setupRightConfetti()
    local image1 = love.graphics.newImage("images/particles/light.png")
    image1:setFilter("linear", "linear")

    local ps = love.graphics.newParticleSystem(image1, 48)
    ps:setColors(1, 0.890625, 0, 0, 0, 1, 0.859375, 1, 0.5234375, 0, 1, 1, 1, 0, 0.984375, 1)
    ps:setDirection(-2.0933437347412)
    ps:setEmissionArea("uniform", 0, baseScreenRatio.y, 0, false)
    ps:setEmissionRate(200.357177734375)
    ps:setEmitterLifetime(0.56413877010345)
    ps:setInsertMode("top")
    ps:setLinearAcceleration(0.45932897925377, 520.62384033203, 0.051036551594734, 541.44677734375)
    ps:setLinearDamping(0.31050637364388, 0.31050637364388)
    ps:setOffset(75, 75)
    ps:setParticleLifetime(4.0770449638367, 4.1288161277771)
    ps:setRadialAcceleration(0, 0)
    ps:setRelativeRotation(false)
    ps:setRotation(-3.1415927410126, 0)
    ps:setSizes(0.76988649368286, 0.53716236352921)
    ps:setSizeVariation(0.76677316427231)
    ps:setSpeed(729.23065185547, 744.74578857422)
    ps:setSpin(1.6669819355011, -2.303195476532)
    ps:setSpinVariation(0.65814697742462)
    ps:setSpread(0.53855872154236)
    ps:setTangentialAcceleration(0, 0)

    return ps
end






function resultsCircle:new(x,y,percent,callback,delay)
    self.sparkles = self:setupSparkles()
    self.goldShit = self:setupGoldShit()
    self.leftConfetti = self:setupLeftConfetti()
    self.rightConfetti = self:setupRightConfetti()
    self.emptyImage = SkinHandler:getImage("Results", "Circle Empty")
    self.fillImage = SkinHandler:getImage("Results", "Circle Fill")
    self.maskImage = SkinHandler:getImage("Results", "Circle Mask")

    self.strongApplause = love.audio.newSource("sounds/results/strong applause.mp3", "static")
    self.weakApplause = love.audio.newSource("sounds/results/weak applause.mp3", "static")
    self.callback = callback or function() end
    self.delay = delay or 0
    self.scoreTickSound = love.audio.newSource("sounds/scoreTick.ogg", "static")


    self.x, self.y = x,y

    self.printablePercent = 0 
    self.percent = percent
    self.doingTween = true

    self.grade = maniaGrades.getGrade(self.percent)

    self.printablePercentLiquidAssValue = 0
    self.tween = Timer.tween(3, self, {printablePercent = self.percent}, "in-out-quint", 
        function()
            self.printablePercent = self.percent
            self.doingTween = false

            if self.grade.grade == "X" then
                self.goldFade = 0
                self.goldFadeStarted = true

                self.goldFadeTween = Timer.tween(1.2, self, {goldFade = 1}, "out-quad")
            end

            Timer.after(1, function()
                self:presentGrade()
            end)
        end
    )

    self.goldShader = love.graphics.newShader("shaders/gold.glsl")
    self.goldShader:send("iResolution", {baseScreenRatio.x, baseScreenRatio.y, 0})
    self.goldFade = 0
    self.goldTime = 0
    self.goldFadeStarted = false

    if self.percent >= 90 then self.sparkle = true; self.useStrongApplauseSound = true end
    if self.percent >= 95 then self.confetti = true end
    
    self.soundEffectsHitTable = {}
    self.font = SkinHandler:getFont("Menu", 230)
    for i = 1,50 do
        table.insert(self.soundEffectsHitTable, false)
    end
    self.fillColor = maniaGrades.getGrade(0).color


    self.squiglyLines = {}

    
    for i = 1,70 do
        local gap = 25
        local slope = 300
        local x1,y1,x2,y2 = 0, baseScreenRatio.y-i*gap, baseScreenRatio.x, (baseScreenRatio.y-i*gap)-slope
        love.graphics.line(x1,y1,x2,y2)
        table.insert(self.squiglyLines, UIsquiglyLine(x1,y1,x2,y1,10,20,200,3,2))

    end
end

function resultsCircle:presentGrade()
    self.gradePresented = true
    self:printablePercentLiquidAss(true)

    if self.grade.grade == "X" then
        self.goldFade = 0
        self.goldFadeTween = Timer.tween(1.2, self, {goldFade = 1}, "out-quad")
    end

    Timer.after(self.delay, function()
        self.callback()
    end)

    if self.useStrongApplauseSound then
        self.strongApplause:play()
    else
        self.weakApplause:play()
    end
end

function resultsCircle:update(dt)
    if self.goldFadeStarted then
        self.goldTime = self.goldTime + dt
    end


    for i, line in ipairs(self.squiglyLines) do
        line:update(dt)
    end

    self.targetColor = maniaGrades.getGrade(self.printablePercent).color

    if math.floor(self.printablePercent) % 2 == 0 and not self.soundEffectsHitTable[math.floor(self.printablePercent) / 2] then

        self.soundEffectsHitTable[math.floor(self.printablePercent) / 2] = true

        local clone = self.scoreTickSound:clone()
        local pitch = remap(self.printablePercent, 0, 100, 0.7, 1)

        clone:setPitch(pitch)
        clone:play()

        self:printablePercentLiquidAss()
    end

    if self.gradePresented then
        if self.sparkle then self.sparkles:update(dt) end
        if self.sparkle and self.goldFadeStarted then
            self.goldShit:update(dt)
        end

        if self.confetti then
            self.leftConfetti:update(dt)
            self.rightConfetti:update(dt)
        end
    end

    if not self.goldFadeStarted then
        if self.colorTween then Timer.cancel(self.colorTween) end

        self.colorTween = Timer.tween(0.15, self.fillColor, {[1] = self.targetColor[1], [2] = self.targetColor[2], [3] = self.targetColor[3]})
    end
end

function resultsCircle:printablePercentLiquidAss(big)
    self.printablePercentLiquidAssValue = (big and 2) or 0.1
    self.printablePercentLiquidAssTween = Timer.tween(1, self, {printablePercentLiquidAssValue = (big and 1) or 0},  "out-elastic")
end

function resultsCircle:draw()
    if self.debug then
        for i = 1,#self.soundEffectsHitTable do
            love.graphics.print(tostring(self.soundEffectsHitTable[i]), 30, 20*i)
        end
    end

    love.graphics.setFont(self.font)

    local printableThing = (self.gradePresented and self.grade.grade) or math.floor(self.printablePercent) .. "%"
    love.graphics.printf(printableThing, self.x-self.emptyImage:getWidth()*(1+self.printablePercentLiquidAssValue)/2, self.y-love.graphics.getFont():getHeight()*(1+self.printablePercentLiquidAssValue)/2, self.emptyImage:getWidth(), "center", nil, 1+self.printablePercentLiquidAssValue, 1+self.printablePercentLiquidAssValue)

    local arc2val = remap(self.printablePercent, 0, 100, 37, -217)
    -- min is 37, max is -217
    love.graphics.stencil(function()
        love.graphics.push()
        love.graphics.translate(baseScreenRatio.x/2, baseScreenRatio.y/2)
        love.graphics.scale(-1, 1)
        love.graphics.translate(-baseScreenRatio.x/2, -baseScreenRatio.y/2)

        love.graphics.arc("fill", "pie", -self.x+baseScreenRatio.x, self.y, 372, math.rad(arc2val), math.rad(-217))
        love.graphics.pop()
    end, "replace", 1)

    love.graphics.setStencilTest("notequal", 1)

    local isGoldRank = self.goldFadeStarted

    if isGoldRank then
        self.goldShader:send("fade", self.goldFade)
        self.goldShader:send("iTime", self.goldTime)
        love.graphics.setShader(self.goldShader)
        love.graphics.setColor(1, 1, 1, 1)
    else
        love.graphics.setColor(self.fillColor)
    end


    love.graphics.draw(self.fillImage, self.x, self.y, nil, 1, 1, self.emptyImage:getWidth()/2, self.emptyImage:getHeight()/2)

    love.graphics.setShader()
    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.setStencilTest()

    love.graphics.draw(self.emptyImage, self.x, self.y, nil, 1, 1, self.emptyImage:getWidth()/2, self.emptyImage:getHeight()/2)

    love.graphics.setBlendMode("add")
    if isGoldRank then
        love.graphics.draw(self.goldShit,self.x, self.y-100)
    else
        love.graphics.draw(self.sparkles, self.x, self.y-100)
    end
    love.graphics.draw(self.leftConfetti, 0, baseScreenRatio.y)
    love.graphics.draw(self.rightConfetti, baseScreenRatio.x, baseScreenRatio.y)

    love.graphics.setBlendMode("alpha")




local mask_shader = love.graphics.newShader[[
   vec4 effect(vec4 color, Image texture, vec2 texture_coords, vec2 screen_coords) {
      if (Texel(texture, texture_coords).rgb == vec3(0.0)) {
         // a discarded pixel wont be applied as the stencil.
         discard;
      }
      return vec4(1.0);
   }
]]
    love.graphics.stencil(function()
        love.graphics.setShader(mask_shader)
        love.graphics.draw(self.maskImage, self.x, self.y, nil, 1, 1, self.emptyImage:getWidth()/2, self.emptyImage:getHeight()/2)
        love.graphics.setShader()
    end, "replace", 1)

    love.graphics.setStencilTest("equal", 1)
    --love.graphics.rectangle("fill", 0, 0, baseScreenRatio.x, baseScreenRatio.y)

    for i, line in ipairs(self.squiglyLines) do
        line:draw()
    end

    love.graphics.setStencilTest()
end


return resultsCircle


