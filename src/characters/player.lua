player = {}

function player:load()
    self.x = 16
    self.y = 0
    self.w = 16
    self.h = 16
    self.state = "fall"
    self.stateprev = "fall"
    self.runspd = 32
    self.fric = 0.8
    self.grounded = false
    self.groundedlastframe = false
    self.jumpheight = 300
    self.gravity = 100
    self.maxfallspd = 600
    self.jumpbufferperiod = 0.3
    self.jumpbuffercurrent = 0
    self.jumpduration = 0.12
    self.jumpcurrentduration = 0
    self.ctperiod = 0.1
    self.ctcurrent = 0
    self.justjumped = false
    self.dx = 0 
    self.dy = 0 
    self.lockmovement = false
    self.collider = world:newCircleCollider(self.x,self.y,self.w/2)
    self.collider:setFixedRotation(true)
    self.collider:setCollisionClass("player")
    self.invincible = false
    self.spritesheet = love.graphics.newImage('Sprites/catsheet.png')
    self.spritew = 16
    self.spriteh = 16
    self.stretchx = 1
    self.stretchy = 1
    self.dash = {}
    self.dash.direction = 'right'
    self.dash.directionangle = 0
    self.dash.directionanglerange = math.pi/4
    self.dash.duration = 0.1
    self.dash.currentduration = 0
    self.dash.distance = 49
    self.dash.cooldown = .1
    self.dash.currentcooldown = 0
    self.dash.x = 0
    self.dash.y = 0
    self.dash.xi = 0
    self.dash.yi = 0
    self.dash.hastarget = false
    self.dash.maxtargetdistance = 128
    self.dash.targetdistance = self.dash.maxtargetdistance
    self.dash.targetangle = 0
    self.dash.targetid = 1
    self.dash.animwidth = 3
    self.dash.animdecay = 1
    self.dash.animangle = 0
    self.dash.force = 128
    self.dash.launchduration = 0.3
    self.dash.hitboxes = {}
    self.dash.hitboxes['1'] = {}
    self.dash.hitboxes['1'].size = 2
    self.dash.hitboxes['1'].damage = 10
    self.dash.hitboxes['1'].idlist = {}
    self.dash.hitboxes['1'].piercecap = 1
    self.dash.hitboxes['2'] = {}
    self.dash.hitboxes['2'].size = 10
    self.dash.hitboxes['2'].damage = 2
    self.dash.hitboxes['2'].idlist = {}
    self.dash.hitboxes['2'].piercecap = 5
    self.dash.hitboxamount = 2
    self.dash.hitboxesactivated = false
    self.attack = {}
    self.attack.damage = 7
    self.attack.xoffset = 10
    self.attack.yoffset = 3
    self.attack.duration = 0.4
    self.attack.currentduration = 0
    self.attack.size = 5
    self.attack.durationstart = self.attack.duration/4
    self.attack.hitboxduration = self.attack.duration*3/4
    self.attack.hitboxdurationcurrent = 0
    self.attack.ing = false
    self.attack.ed = false
    self.attack.hitbox = nil
    self.attack.force = 512
    self.attack.angle = -math.pi/6 
    self.attack.launchduration = 0.1
    self.attack.idlist = {}
    self.attack.sheet = love.graphics.newImage('Sprites/attacksheet.png')
    self.attack.grid = anim8.newGrid(self.attack.size*2,self.attack.size*2,self.attack.sheet:getWidth(),self.attack.sheet:getHeight())
    self.attack.anims = {}
    self.attack.anims['righta'] = anim8.newAnimation(self.attack.grid('1-4',1),(self.attack.duration - self.attack.durationstart)/4)
    self.attack.anims['lefta'] = self.attack.anims['righta']:clone():flipH()
    self.attack.anims['rightb'] = anim8.newAnimation(self.attack.grid('1-4',2),(self.attack.duration - self.attack.durationstart)/4)
    self.attack.anims['leftb'] = self.attack.anims['rightb']:clone():flipH()
    self.attack.anims['currenta'] = self.attack.anims.righta
    self.attack.anims['currentb'] = self.attack.anims.rightb
    self.anims = {}
    self.anims.grid = anim8.newGrid(self.spritew,self.spriteh,self.spritesheet:getWidth(),self.spritesheet:getHeight())
    self.anims['a'] = {}
    self.anims['a']['runright'] = anim8.newAnimation(self.anims.grid('1-3',1),0.1)
    self.anims['a']['runleft'] = self.anims.a['runright']:clone():flipH()
    self.anims['a']['attackright'] = anim8.newAnimation(self.anims.grid('1-4',2),self.attack.duration/4)
    self.anims['a']['attackleft'] = self.anims.a['attackright']:clone():flipH()
    self.anims['b'] = {}
    self.anims['b']['runright'] = anim8.newAnimation(self.anims.grid('1-3',3),0.1)
    self.anims['b']['runleft'] = self.anims.b['runright']:clone():flipH()
    self.anims['b']['attackright'] = anim8.newAnimation(self.anims.grid('1-4',4),self.attack.duration/4)
    self.anims['b']['attackleft'] = self.anims.b['attackright']:clone():flipH()
    self.anims.a.current = self.anims.a.runright
    self.anims.b.current = self.anims.b.runright
    self.anims.currentname = 'run'
    self.anims.direction = 'right'
    self.anims.directionnumber = 1
    self.anims.show = true
    self.squish = {}
    self.squish.rise = {}
    self.squish.rise.duration = 0.05
    self.squish.rise.amplitude = 0.4
    self.squish.rise.returnrate = 2
    self.squish.fall = {}
    self.squish.fall.duration = 0.11
    self.squish.fall.amplitude = -0.4
    self.squish.fall.returnrate = 2
    self.squish.currentduration = 0
    self.squish.currentamplitude = 0
    self.wholestate = "normal"
    self.charge = 0
    self.chargedecaymult = 1
    self.combo = 0
    self.combodelay = 3
    self.combodelaycurrent = 0
    self.damagemult = 1
    self.scoremult = 1
    self.score = 0
end

function player:update(dt)
    
    if not self.lockmovement then
        self:move(dt)
        self:attack_update(dt)
    end

    --debug
    
    if debug then
        if inputs["cheat"] then
            self.grounded = true
            self.state = "ground"
        end
    end

    --dash

    if self.dash.currentcooldown > 0 and self.state ~= "dash" then
        self.dash.currentcooldown = math.max(self.dash.currentcooldown - dt,0)
    end

    if self.state == "dash" then
        self.dash.currentduration = math.max(self.dash.currentduration - dt,0)
        if not self.dash.hitboxesactivated then
            self.dash.hitboxesactivated = true
            for i=1, self.dash.hitboxamount do
                self.dash.hitboxes[tostring(i)].hitbox = world:newCircleCollider((self.dash.xi + self.x)/2,(self.dash.yi + self.y)/2,self.dash.hitboxes[tostring(i)].size)
                self.dash.hitboxes[tostring(i)].hitbox:setCollisionClass("playerattack")
                self.dash.hitboxes[tostring(i)].idlist = {}
            end
        end
        self.dx, self.dy = 0, 0
        self.dash.animangle = math.atan2(self.y - self.dash.yi, self.x - self.dash.xi)
        if self.collider:enter("platform") then
            local groundcoldata = self.collider:getEnterCollisionData('platform')
            groundcolx, groundcoly = groundcoldata.contact:getNormal()
            if groundcoly <= -0.8 and self.collider:getY() < groundcoldata.collider:getY() then
                self.dy = -1/dt
                self.grounded = true
                self.stateprev = "ground"
            end
        end

        if self.collider:exit("platform") then
            self.grounded = false
            self.stateprev = "prefall"
            self.ctcurrent = self.ctperiod
        end

        if self.dash.currentduration <= 0 then
            self.dash.currentcooldown = self.dash.currentcooldown
            self.state = self.stateprev
            self.grounded = false
            self.dy = -self.gravity - 1
            self.lockmovement = false
            self.invincible = false
            self.anims.show = true
            for i=1, self.dash.hitboxamount do
                if self.dash.hitboxes[tostring(i)].hitbox ~= nil then
                    self.dash.hitboxes[tostring(i)].hitbox:destroy()
                    self.dash.hitboxes[tostring(i)].hitbox = nil
                end
            end
        end
    end

    if inputs.button2justpressed and self.dash.currentcooldown <= 0 then
       self.stateprev = self.state
       self.state = "dash"
       self.lockmovement = true
       self.invincible = true
       self.anims.show = false
       self.dash.currentduration = self.dash.duration
       self.dash.currentcooldown = self.dash.cooldown
       self.dash.direction = getinputdirection(true)
       if self.dash.direction == "upright" then
            self.dash.directionangle = math.pi/-4
       elseif self.dash.direction == "up" then
            self.dash.directionangle = math.pi/-2
       elseif self.dash.direction == "upleft" then
            self.dash.directionangle = math.pi*3/-4
       elseif self.dash.direction == "left" then
            self.dash.directionangle = math.pi
       elseif self.dash.direction == "downleft" then
            self.dash.directionangle = math.pi*3/4
       elseif self.dash.direction == "down" then
            self.dash.directionangle = math.pi/2
       elseif self.dash.direction == "downright" then
            self.dash.directionangle = math.pi/4
       else
            self.dash.directionangle = 0
       end
       self.dash.x = self.x + self.dash.distance/2*math.cos(self.dash.directionangle)
       self.dash.y = self.y + self.dash.distance/2*math.sin(self.dash.directionangle)
       self.dash.hastarget = false
       self.dash.targetdistance = self.dash.maxtargetdistance
       for i, enem in pairs(enemy.enemies) do
            if math.atan2(enem.y - self.y, enem.x - self.x) <= self.dash.directionangle + self.dash.directionanglerange and math.atan2(enem.y - self.y, enem.x - self.x) >= self.dash.directionangle - self.dash.directionanglerange and math.sqrt((enem.x - self.x)^2 + (enem.y - self.y)^2) < self.dash.targetdistance then
                self.dash.targetangle = math.atan2(enem.y - self.y, enem.x - self.x)
                self.dash.targetdistance = math.sqrt((enem.x - self.x)^2 + (enem.y - self.y)^2)
                self.dash.targetid = i
                self.dash.hastarget = true
            end
        end
        if self.dash.hastarget then
            self.dash.directionangle = self.dash.targetangle
            self.dash.x = enemy.enemies[self.dash.targetid].x + self.dash.distance/2*math.cos(self.dash.directionangle)
            self.dash.y = enemy.enemies[self.dash.targetid].y + self.dash.distance/2*math.sin(self.dash.directionangle)
        end
        self.dash.xi, self.dash.yi = self.x, self.y
        self.dx, self.dy = (self.dash.x + self.dash.distance/2*math.cos(self.dash.directionangle) - self.x)/dt, (self.dash.y + self.dash.distance/2*math.sin(self.dash.directionangle) - self.y)/dt
        self.dash.animangle = self.dash.directionangle
        self.dash.hitboxesactivated = false
        sfx.dash:setPitch(0.9 + 0.2*love.math.random())
        sfx.dash:stop()
        sfx.dash:play()
        if ui.tutorial.level == 2 then
            ui.tutorial.left = ui.tutorial.left - 1
        end
    end

    --updating movement

    self.collider:setLinearVelocity(self.dx,self.dy)
    world:update(gs.dt)
    self.x = self.collider:getX()
    self.y = self.collider:getY()

    --wrap around screen

    --if self.x > love.graphics.getWidth()/gs.scale then
      --  self.x = 0
    --elseif self.x < 0 then
    --    self.x = love.graphics.getWidth()/gs.scale
    --end

    self.collider:setPosition(self.x,self.y)

    self:animate(dt)

    self:chargeupdate(dt)
    --camera

    cam.x = math.max(player.x,love.graphics.getWidth()/2)
    cam.y = math.max(player.y,love.graphics.getHeight()/2)
    cam.x = love.graphics.getWidth()/2
    cam.y = love.graphics.getHeight()/2
end

function player:move(dt)
    --running

    self.dx = self.dx + self.runspd*axis(inputs["right"],inputs["left"])

    --friction
    self.dx = self.dx * self.fric
    if math.abs(self.dx) <= 1 then
        self.dx = 0
    end

    --gravity
    if self.state ~= "jump" then
        self.dy = self.dy + self.gravity
    end
    self.dy = math.min(self.dy,self.maxfallspd)
    
    --landing and falling
    
    self.justjumped = false

    if self.ctcurrent > 0 then
        self.ctcurrent = math.max(self.ctcurrent - dt, 0)
        if inputs["button1justpressed"] then
            self.dy = -self.jumpheight
            self.grounded = false
            self.state = "jump"
            self.jumpcurrentduration = self.jumpduration
            self.ctcurrent = 0
            self.justjumped = true
            self.squish.currentduration = self.squish.rise.duration
            self.squish.currentamplitude = 0
            sfx.jump:stop()
            sfx.jump:play()
            if ui.tutorial.level == 1 then
                ui.tutorial.left = ui.tutorial.left - 1
            end
        end
    end

    if self.collider:exit("platform") then
        self.grounded = false
        if self.state ~= "jump" then
            self.state = "prefall"
            self.ctcurrent = self.ctperiod
            if self.groundedlastframe then
                self.dy = -self.gravity - 1
            end
        end
    end

    if self.collider:enter("platform") then
        local groundcoldata = self.collider:getEnterCollisionData('platform')
        groundcolx, groundcoly = groundcoldata.contact:getNormal()
        if groundcoly <= -0.8 and self.collider:getY() < groundcoldata.collider:getY() then
            self.grounded = true
            self.state = "ground"
            self.squish.currentduration = self.squish.fall.duration
            self.squish.currentamplitude = 0
        end
    end

    --jumping

    if self.jumpbuffercurrent > 0 then
        self.jumpbuffercurrent = math.max(self.jumpbuffercurrent - dt, 0)
        if not inputs["button1"] then
            self.jumpbuffercurrent = 0
        end
    end

    if inputs["button1justpressed"] then
        self.jumpbuffercurrent = self.jumpbufferperiod
    end

    if self.grounded then
        self.dy = 0
        if self.jumpbuffercurrent > 0 then
            self.dy = -self.jumpheight
            self.grounded = false
            self.state = "jump"
            self.jumpcurrentduration = self.jumpduration
            self.jumpbuffercurrent = 0
            self.justjumped = true
            self.squish.currentduration = self.squish.rise.duration
            self.squish.currentamplitude = 0
            sfx.jump:stop()
            sfx.jump:play()
            if ui.tutorial.level == 1 then
                ui.tutorial.left = ui.tutorial.left - 1
            end
        elseif self.groundedlastframe then
            if self.squish.currentduration > 0 then
                self.squish.currentamplitude = math.max(self.squish.currentamplitude + (self.squish.fall.amplitude/self.squish.fall.duration)*dt, self.squish.fall.amplitude)
                self.squish.currentduration = math.max(self.squish.currentduration - dt, 0)
            elseif self.squish.currentamplitude < 0 then
                self.squish.currentamplitude = math.min(self.squish.currentamplitude - (self.squish.fall.amplitude/self.squish.fall.duration)*dt*(self.squish.fall.returnrate),0)
            end
        end
    end

    if self.state == "jump" and not self.justjumped then
        if inputs["button1"] and self.jumpcurrentduration > 0 then
            self.dy = self.dy - self.jumpheight * math.min(dt,self.jumpcurrentduration)
            self.jumpcurrentduration = self.jumpcurrentduration - dt
            if self.squish.currentduration > 0 then
                self.squish.currentamplitude = math.min(self.squish.currentamplitude + (self.squish.rise.amplitude/self.squish.rise.duration)*dt, self.squish.rise.amplitude)
                self.squish.currentduration = math.max(self.squish.currentduration - dt,0)
            end
        else
            self.state = "prefall"
            self.jumpcurrentduration = 0
            self.squish.currentduration = 0
        end
    end

    if self.state == "prefall" then
        if self.dy >= 0 then
            self.state = "fall"
        end
    end

    if self.state == "prefall" or self.state == "fall" then
        if self.squish.currentamplitude > 0 then
            self.squish.currentamplitude = math.max(self.squish.currentamplitude - (self.squish.rise.amplitude/self.squish.rise.duration)*dt*(self.squish.rise.returnrate),0)
        end
    end

    if self.grounded then
        self.groundedlastframe = true
    else
        self.groundedlastframe = false
    end
end

function player:attack_update(dt)
    --attack

    if self.attack.hitboxdurationcurrent > 0 then
        self.attack.anims.currenta:update(dt)
        self.attack.anims.currentb:update(dt)
        self.attack.hitboxdurationcurrent = math.max(self.attack.hitboxdurationcurrent - dt, 0)
        if self.attack.hitbox ~= nil then
            self.attack.hitbox:setLinearVelocity((player.x + (self.attack.xoffset*self.anims.directionnumber)-self.attack.hitbox:getX())/gs.dt,(player.y + (self.attack.yoffset)-self.attack.hitbox:getY())/gs.dt)
        end
    end

    if self.attack.ing then
        if self.attack.currentduration > 0 then
            if self.attack.durationstart <= self.attack.duration - self.attack.currentduration and self.attack.durationstart >= self.attack.duration - self.attack.currentduration - dt then
                if self.attack.hitbox ~= nil then
                    self.attack.hitbox:destroy()
                    self.attack.hitbox = nil
                end
                self.attack.hitbox = world:newCircleCollider(self.x+(self.attack.xoffset*self.anims.directionnumber),self.y+self.attack.yoffset,self.attack.size)
                self.attack.hitbox:setCollisionClass('playerattack')
                sfx.scratch:stop()
                sfx.scratch:play()
                self.attack.hitboxdurationcurrent = self.attack.hitboxduration - (self.attack.durationstart - (self.attack.duration + self.attack.currentduration + dt))
                self.attack.ed = true
                self.attack.anims.currenta = self.attack.anims[self.anims.direction..'a']
                self.attack.anims.currenta:gotoFrame(1)
                self.attack.anims.currenta:update(self.attack.durationstart - (self.attack.duration + self.attack.currentduration + dt))
                self.attack.anims.currentb = self.attack.anims[self.anims.direction..'b']
                self.attack.anims.currentb:gotoFrame(1)
                self.attack.anims.currentb:update(self.attack.durationstart - (self.attack.duration + self.attack.currentduration + dt))
            end
            self.attack.currentduration = math.max(self.attack.currentduration - dt, 0)
        else
            if self.attack.hitbox ~= nil then
                self.attack.hitbox:destroy()
                self.attack.hitbox = nil
            end
            if not self.attack.ed then
                self.attack.hitbox = world:newCircleCollider(self.x+(self.attack.xoffset*self.anims.directionnumber),self.y+self.attack.yoffset,self.attack.size)
                self.attack.hitbox:setCollisionClass('playerattack')
                sfx.scratch:stop()
                sfx.scratch:play()
                self.attack.hitboxdurationcurrent = self.attack.hitboxduration - dt
                self.attack.ed = true
                self.attack.anims.currenta:gotoFrame(1)
                self.attack.anims.currenta:update(self.attack.durationstart - (self.attack.duration + self.attack.currentduration + dt))
                self.attack.anims.currentb = self.attack.anims[self.anims.direction..'b']
                self.attack.anims.currentb:gotoFrame(1)
                self.attack.anims.currentb:update(self.attack.durationstart - (self.attack.duration + self.attack.currentduration + dt))
            end
            self.attack.ing = false
            self.anims.currentname = 'run'
        end
    end
    
    if self.attack.hitboxdurationcurrent <= 0 then
        self.attack.ed = false
        if self.attack.hitbox ~= nil then
            self.attack.hitbox:destroy()
            self.attack.hitbox = nil
        end
    end

    if inputs.button3justpressed and not self.attack.ing then
        self.attack.ing = true
        self.attack.ed = false
        self.attack.currentduration = self.attack.duration
        self.anims.currentname = 'attack'
        self.anims.a.attackright:gotoFrame(1)
        self.anims.a.attackleft:gotoFrame(1)
        self.attack.idlist = {}
        if ui.tutorial.level == 3 then
            ui.tutorial.left = ui.tutorial.left - 1
        end
    end
end

function player:animate(dt)

    --updating animation

    local hmoveaxis = axis(inputs.right,inputs.left)
    if hmoveaxis == 1 then
        if self.anims.direction ~= 'right' then
            self.anims.a[self.anims.currentname..'right']:gotoFrame(self.anims.a[self.anims.currentname..self.anims.direction].position)
        end
        self.anims.direction = 'right'
    elseif hmoveaxis == -1 then
        if self.anims.direction ~= 'left' then
            self.anims.a[self.anims.currentname..'left']:gotoFrame(self.anims.a[self.anims.currentname..self.anims.direction].position)
        end
        self.anims.direction = 'left'
    end

    self.anims.a.current = self.anims.a[self.anims.currentname..self.anims.direction]
    self.anims.b.current = self.anims.b[self.anims.currentname..self.anims.direction]

    if self.anims.currentname == 'run' and not self.lockmovement then
        if hmoveaxis ~= 0 then
            self.anims.a.current:update(dt)
        end
    end

    if self.anims.currentname == 'attack' and not self.lockmovement then
        self.anims.a.current:update(dt)
    end

    if self.anims.direction == 'right' then
        self.anims.directionnumber = 1
    else
        self.anims.directionnumber = -1
    end

    self.anims.b.current:gotoFrame(self.anims.a.current.position)

    self.stretchx = 1 - self.squish.currentamplitude
    self.stretchy = 1 + self.squish.currentamplitude

end

function player:chargeupdate(dt)

    self.charge = clamp(self.charge,0,100)

    if self.wholestate == 'super' then
        self.charge = self.charge - gs.dt*10*self.chargedecaymult
        self.damagemult = self.damagemult + gs.dt/100
        self.scoremult = self.scoremult + gs.dt/50
        self.chargedecaymult = self.chargedecaymult + gs.dt/300
        if self.charge <= 0 then
            self.wholestate = 'normal'
            shaders:switch('b')
            music.sideb:play()
            music.sidea:stop()
            self.damagemult = 1
            self.scoremult = 1
        end
    end

    if inputs.button4 and self.charge >= 85 and self.wholestate == 'normal' then
        self.wholestate = 'super'
        shaders:switch('a')
        self.chargedecaymult = 1
        self.damagemult = 1.1
        self.scoremult = 1.3
        music.sidea:stop()
        music.sidea:play()
        music.sideb:pause()
    end

    self.charge = clamp(self.charge,0,100)

    if self.combo > 0 then
        if self.combodelaycurrent <= 0 then
            self.combo = 0
        else 
            self.combodelaycurrent = self.combodelaycurrent - gs.dt
        end
    end
end

function player:draw(side)
    --cam:attach()
    if true then
        if self.anims.show then
            self.anims[side].current:draw(self.spritesheet,self.x,self.y,0,self.stretchx,self.stretchy,self.spritew/2,self.spriteh/2)
        end
        if self.state == "dash" then
            love.graphics.setColor(0,0,0)
            for i = (self.dash.animwidth-1)/-2 - 1, (self.dash.animwidth-1)/2 + 1 do
                love.graphics.line(self.dash.xi+i*math.cos(self.dash.animangle+math.pi/2)+math.abs(i)*self.dash.animdecay*math.cos(self.dash.animangle),self.dash.yi+i*math.sin(self.dash.animangle+math.pi/2)+math.abs(i)*self.dash.animdecay*math.sin(self.dash.animangle),self.x+i*math.cos(self.dash.animangle+math.pi/2)-math.abs(i)*self.dash.animdecay*math.cos(self.dash.animangle),self.y+i*math.sin(self.dash.animangle+math.pi/2)-math.abs(i)*self.dash.animdecay*math.sin(self.dash.animangle))
            end
            if side == 'b' then
                love.graphics.setColor(247/255,118/255,34/255)
            else
                love.graphics.setColor(24/255,20/255,37/255)
            end
            for i = (self.dash.animwidth-1)/-2, (self.dash.animwidth-1)/2 do
                love.graphics.line(self.dash.xi+i*math.cos(self.dash.animangle+math.pi/2)+math.abs(i)*self.dash.animdecay*math.cos(self.dash.animangle),self.dash.yi+i*math.sin(self.dash.animangle+math.pi/2)+math.abs(i)*self.dash.animdecay*math.sin(self.dash.animangle),self.x+i*math.cos(self.dash.animangle+math.pi/2)-math.abs(i)*self.dash.animdecay*math.cos(self.dash.animangle),self.y+i*math.sin(self.dash.animangle+math.pi/2)-math.abs(i)*self.dash.animdecay*math.sin(self.dash.animangle))
            end
            love.graphics.setColor(1,1,1)
        end
        if self.attack.ed then
            if self.attack.hitbox ~= nil then
                self.attack.anims['current'..side]:draw(self.attack.sheet,self.attack.hitbox:getX(),self.attack.hitbox:getY(),0,1,1,self.attack.size,self.attack.size)
            end
        end
        if debug and true then
            world:draw()
        end
    --cam:detach()
    end
    if debug and false then
        love.graphics.print(self.state,0,0)
        love.graphics.print(booltostring(self.grounded),0,12)
        love.graphics.print(self.dx,0,24)
        love.graphics.print(self.dy,0,36)
        love.graphics.print(self.jumpcurrentduration,0,48)
    end

end