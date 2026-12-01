enemy = {}

function enemy:load()
    self.enemies = {}
    self.types = {}
    self.id = 1
    self.gravity = player.gravity/4
    self.wave = 0
    self.tonextwave = 10
    self.tonextwavecurrent = self.tonextwave
    self.tonextwavemultiplier = 1.2
    self.maxenemies = 20
    self.maxmaxenemies = 70
    self.maxenemiescurrent = self.maxenemies
    self.enemyamountmultiplier = 1.06
    self.hpmultiplier = 1.03
    self.spdmultiplier = 1.1
    self.spawnspeed = 5
    self.minspawnspeed = 1
    self.currentspawnduration = 0
    self.spawnspeedmultiplier = 0.93
    self:createtype("ground",'circle',true,50,32,29,love.graphics.newImage('Sprites/mantissheet.png'),32,29,{{'walkleft','1-4',1,0.1},{'walkright','1-4',2,0.1}},1,2,2,{{'spd', 6},{'friction',0.9},{'animdirection','right'}})
    self:createtype("fly",'circle',false,40,26,26,love.graphics.newImage('Sprites/mothsheet.png'),26,26,{{'flyleft','1-4',1,0.1},{'flyright','1-4',2,0.1}},1,2,2,{{'spd', 3},{'friction',0.95},{'amplitude', 8}, {'period', 1},{'currentamplitude',0},{'currentperiod',0},{'flydistance',48}})
    self:spawn("ground",0,0)
    self:spawn("ground",64,32)
    self:spawn("fly",0,64)
end

function enemy:update(dt)
    
    enemcount = table_size(self.enemies)

    for i, q in pairs(self.types) do
        for i, body in pairs(self[q.enemtype].death) do
            body.a = body.a - dt
            if body.a <= 0 then
                table.remove(self[q.enemtype].death,i)
            end
        end
    end

    for i, enem in pairs(self.enemies) do
        enem:update(dt)
        if enem.hp <= 0 then
            if enem.collider ~= nil then
                enem.collider:destroy()
            end
            local body = {x=enem.x,y=enem.y,direction=enem.animdirection,a=1}
            table.insert(self[enem.type].death,body)
            table.remove(self.enemies,i)
            self.tonextwavecurrent = math.max(self.tonextwavecurrent - 1,0)
        end
    end

    if self.currentspawnduration > 0 then
        self.currentspawnduration = math.max(self.currentspawnduration - gs.dt, 0)
        if player.wholestate == 'super' then
            self.currentspawnduration = self.currentspawnduration/3
        end
    elseif table_size(self.enemies) < self.maxenemiescurrent or player.wholestate == 'super' and table_size(self.enemies) < self.maxenemiescurrent*1.25 then
        local spawnseed = 2*love.math.random() - 1
        if math.abs(spawnseed) > 0.5 then
            self:spawn("fly",384+(320*sgn(spawnseed)),12)
        else
            self:spawn("ground",384+(320*sgn(spawnseed)),32)
        end
        self.currentspawnduration = math.max(self.spawnspeed*self.spawnspeedmultiplier^self.wave,self.minspawnspeed)
    end

    if table_size(self.enemies) <= 3 then
        local spawnseed = 2*love.math.random() - 1
        if math.abs(spawnseed) > 0.5 then
            self:spawn("fly",384+(320*sgn(spawnseed)),12)
        else
            self:spawn("ground",384+(320*sgn(spawnseed)),32)
        end
        self.currentspawnduration = math.max(self.spawnspeed*self.spawnspeedmultiplier^self.wave,self.minspawnspeed)
    end

    if self.tonextwavecurrent <= 0 then
        self.wave = self.wave + 1
        self.tonextwavecurrent = math.floor(self.tonextwave*(self.tonextwavemultiplier)^self.wave)
        self.maxenemiescurrent = math.min(math.floor(self.maxenemies*(self.enemyamountmultiplier)^self.wave),self.maxmaxenemies)
    end
end

function enemy:draw(side)
    --cam:attach()
    if true then
        for i, q in pairs(self.types) do
            for i, body in pairs(self[q.enemtype].death) do
                love.graphics.setColor(1,1,1,body.a)
                self[q.enemtype]['death'..body.direction..side]:draw(self[q.enemtype].sheet,body.x,body.y,0,1,1,self[q.enemtype].w/2,self[q.enemtype].h/2)
            end
        end
        love.graphics.setColor(1,1,1,1)
        for i, enem in pairs(self.enemies) do
            enem.x, enem.y = enem.collider:getPosition()
            enem.anims[side].current:draw(enem.sheet,enem.x,enem.y,0,1,1,enem.w/2,enem.h/2)
        end
    end
    --cam:detach()
end

function enemy:spawn(type,x,y)
    local enem = {}
    enem.type = type
    enem.x = x
    enem.y = y
    enem.dx = 0
    enem.canmove = true
    enem.launchduration = 0
    if self[type].gravity then
        enem.dy = self.gravity + 1
        enem.grounded = false
    else
        enem.dy = 0
    end
    enem.w = self[type].w
    enem.h = self[type].h
    enem.hp = self[type].hp * (self.hpmultiplier)^self.wave
    if self[type].collider == 'circle' then
        enem.collider = world:newCircleCollider(enem.x,enem.y,enem.h/2)
        enem.collider:setCollisionClass('enemy')
    end
    enem.gravity = self[type].gravity
    enem.sheet = self[type].sheet
    enem.grid = self[type].grid
    enem.anims = {}
    enem.anims['a'] = {}
    enem.anims['b'] = {}
    local animrandom = (0.1*love.math.random() - 0.025)
    for i, anim in pairs(self[type].anims) do
        enem.anims['a'][anim[1]] = anim8.newAnimation(enem.grid(anim[2],anim[3]),anim[4]+animrandom)
        enem.anims['b'][anim[1]] = anim8.newAnimation(enem.grid(anim[2],anim[3]+self[type].animlines),anim[4]+animrandom)
        if i == 1 then
            enem.anims.a.current = enem.anims['a'][anim[1]]
            enem.anims.b.current = enem.anims['b'][anim[1]]
        end
    end
    for i, parameters in pairs(self[type].extraparameters) do
        enem[parameters[1]] = parameters[2]
    end
    if enem['spd'] ~= nil then
        local spdrandom = (0.1*love.math.random() - 0.025)
        enem['spd'] = enem['spd'] + spdrandom
        enem['spd'] = enem['spd'] * (self.spdmultiplier^self.wave)
    end 
    function enem:launch(dx,dy,duration)
        self.dx = dx
        self.dy = dy
        self.canmove = false
        self.launchduration = duration
    end

    function enem:update(dt)
        if self.launchduration > 0 then
            self.launchduration = math.max(self.launchduration - gs.dt,0)
            if self.launchduration <= 0 then
                self.canmove = true
            end
        end
        if self.gravity then
            self.dy = self.dy + enemy.gravity
            if not self.grounded then
                if self.collider:enter("platform") then
                    local groundcoldata = self.collider:getEnterCollisionData('platform')
                    groundcolx, groundcoly = groundcoldata.contact:getNormal()
                    if groundcoly <= -0.8 and enem.collider:getY() < groundcoldata.collider:getY() then
                        self.grounded = true
                    end
                end
            else
                self.dy = math.min(self.dy, 0)
                if self.collider:exit("platform") then
                    self.grounded = false
                end
            end
        end
        if self.type == "ground" then
            if self.canmove then
                if math.abs(player.x - self.x) >= 256 then 
                    self.dx = self.dx + (self.spd * sgn(player.x-self.x) * 8)
                else
                    self.dx = self.dx + (self.spd * sgn(player.x-self.x))
                end
                self.dx = self.dx * self.friction
            end
            local hmoveaxis = sgn(player.x - self.x)
            if hmoveaxis == 1 then
                if self.animdirection ~= 'right' then
                    self.anims.a.walkright:gotoFrame(self.anims.a.walkleft.position)
                end
                self.animdirection = 'right'
            elseif hmoveaxis == -1 then
                if self.animdirection ~= 'left' then
                    self.anims.a.walkleft:gotoFrame(self.anims.a.walkright.position)
                end
                self.animdirection = 'left'
            end
            self.anims.a.current = self.anims.a['walk'..self.animdirection]
            self.anims.b.current = self.anims.b['walk'..self.animdirection]
            self.anims.a.current:update(dt)
        end
        if self.type == "fly" then
            if self.canmove then
                if math.abs(player.x - self.x) >= 256 then 
                    self.dx = self.dx + (self.spd * sgn(player.x-self.x) * 8)
                else
                    self.dx = self.dx + (self.spd * sgn(player.x-self.x))
                end
                self.dx = self.dx * self.friction
            end
            
            self.currentperiod = self.currentperiod + 1/60
            if self.currentperiod > self.period then
                for i=1, math.floor(self.currentperiod/self.period) do
                    self.currentperiod = self.currentperiod - self.period
                end
            end
            if self.canmove then
                self.dy = (math.sin(self.currentperiod*2*math.pi/self.period)*self.amplitude-self.currentamplitude)*(gs.dt^-1)
                self.currentamplitude = math.sin(self.currentperiod*2*math.pi/self.period)*self.amplitude
                if math.abs(self.y - player.y) >= self.flydistance then
                    self.dy = math.abs(self.dy)*sgn(player.y - self.y)
                end
            end
            local hmoveaxis = sgn(player.x - self.x)
            if hmoveaxis == 1 then
                if self.animdirection ~= 'right' then
                    self.anims.a.flyright:gotoFrame(self.anims.a.flyleft.position)
                end
                self.animdirection = 'right'
            elseif hmoveaxis == -1 then
                if self.animdirection ~= 'left' then
                    self.anims.a.flyleft:gotoFrame(self.anims.a.flyright.position)
                end
                self.animdirection = 'left'
            end
            self.anims.a.current = self.anims.a['fly'..self.animdirection]
            self.anims.b.current = self.anims.b['fly'..self.animdirection]
            self.anims.a.current:update(dt)
        end

        self.anims.b.current:gotoFrame(self.anims.a.current.position)
        if inputs.cheat and debug then
            self:launch(128,-64,0.3)
        end
        if self.collider:enter('playerattack') then
            local attackcol = self.collider:getEnterCollisionData('playerattack')
            if attackcol.collider == player.attack.hitbox then
                if player.attack.idlist[self.id] == nil then
                    sfx.hit:stop()
                    sfx.hit:play()
                    if player.wholestate == 'super' then
                        player.damagemult = player.damagemult + 0.03
                        player.scoremult = player.scoremult + 0.05
                        player.chargedecaymult = player.chargedecaymult + 0.01
                    end
                    self.hp = self.hp - player.attack.damage*player.damagemult
                    player.combo = player.combo + 1
                    player.combodelaycurrent = player.combodelay
                    player.charge = player.charge + (player.attack.damage * math.max(math.log(player.combo-4)/math.log(2),1))
                    player.score = player.score + math.ceil(player.attack.damage * math.max(math.log(player.combo-4)/math.log(2),1) * player.damagemult * player.scoremult)
                    player.attack.idlist[self.id] = true
                    if player.attack.anims.currenta == player.attack.anims.righta then
                        ui.numbers:add(math.floor(player.attack.damage*player.damagemult),'battle',self.x+16*math.cos(player.attack.angle),self.y+16*math.sin(player.attack.angle),1,24/255,20/255,37/255,247/255,118/255,34/255)
                        self:launch(player.attack.force*math.cos(player.attack.angle),player.attack.force*math.sin(player.attack.angle),player.attack.launchduration)
                    else
                        ui.numbers:add(math.floor(player.attack.damage*player.damagemult),'battle',self.x+16*math.cos(player.attack.angle-((math.abs(-math.pi/2-player.attack.angle)*2))),self.y+16*math.sin(player.attack.angle-((math.abs(-math.pi/2-player.attack.angle)*2))),1,24/255,20/255,37/255,247/255,118/255,34/255)
                        self:launch(player.attack.force*math.cos(player.attack.angle-((math.abs(-math.pi/2-player.attack.angle)*2))),player.attack.force*math.sin(player.attack.angle-((math.abs(-math.pi/2-player.attack.angle)*2))),player.attack.launchduration)
                    end
                end
            else
                for i=1, player.dash.hitboxamount do
                    if attackcol.collider == player.dash.hitboxes[tostring(i)].hitbox then
                        if player.dash.hitboxes[tostring(i)].idlist[self.id] == nil and table_size(player.dash.hitboxes[tostring(i)].idlist) < player.dash.hitboxes[tostring(i)].piercecap then
                            sfx.hit:stop()
                            sfx.hit:play()
                            if player.wholestate == 'super' then
                                player.damagemult = player.damagemult + 0.03
                                player.scoremult = player.scoremult + 0.05
                                player.chargedecaymult = player.chargedecaymult + 0.01
                            end
                            self.hp = self.hp - player.dash.hitboxes[tostring(i)].damage*player.damagemult
                            player.combo = player.combo + 1
                            player.combodelaycurrent = player.combodelay
                            player.charge = player.charge + (player.dash.hitboxes[tostring(i)].damage * math.max(math.log(player.combo-4)/math.log(2),1))
                            player.score = player.score + math.ceil(player.dash.hitboxes[tostring(i)].damage * math.max(math.log(player.combo-4)/math.log(2),1) * player.damagemult * player.scoremult)
                            ui.numbers:add(math.floor(player.dash.hitboxes[tostring(i)].damage*player.damagemult),'battle',self.x+16*math.cos(player.dash.animangle),self.y+16*math.sin(player.dash.animangle),1,24/255,20/255,37/255,247/255,118/255,34/255)
                            self:launch(player.dash.force*math.cos(player.dash.animangle),player.dash.force*math.sin(player.dash.animangle),player.dash.launchduration)
                        end
                    end
                end
            end
        elseif self.collider:enter('player') and not player.invincible then
            if player.wholestate == 'super' then
                player.charge = math.max(player.charge - 3,0)
            else
                player.charge = math.max(player.charge - 1,0)
            end
        end
        self.collider:setLinearVelocity(self.dx,self.dy)
    end

    enem.id = self.id
    self.id = self.id + 1
    table.insert(self.enemies,enem)
end

function enemy:createtype(name,collider,gravity,hp,w,h,sheet,spritew,spriteh,anims,deathleft,deathright,animlines,extraparameters)
    self[name] = {}
    table.insert(self.types,{enemtype=name})
    self[name].collider = collider
    self[name].gravity = gravity
    self[name].hp = hp
    self[name].w = w
    self[name].h = h
    self[name].sheet = sheet
    self[name].spritew = spritew
    self[name].spriteh = spriteh
    self[name].grid = anim8.newGrid(self[name].spritew,self[name].spriteh,self[name].sheet:getWidth(),self[name].sheet:getHeight())
    self[name].anims = anims
    self[name]['deathlefta'] = anim8.newAnimation(self[name].grid('1-1',deathleft),1)
    self[name]['deathrighta'] = anim8.newAnimation(self[name].grid('1-1',deathright),1)
    self[name]['deathleftb'] = anim8.newAnimation(self[name].grid('1-1',deathleft + animlines),1)
    self[name]['deathrightb'] = anim8.newAnimation(self[name].grid('1-1',deathright + animlines),1)
    self[name].death = {}
    self[name].animlines = animlines
    self[name].extraparameters = extraparameters
end
