menu = {}

function menu:load()
    self.sheet = love.graphics.newImage('Sprites/menusheet.png')
    self.grid = anim8.newGrid(192,128,self.sheet:getWidth(),self.sheet:getHeight())
    self.scale = gs.scale
    self['anima'] = anim8.newAnimation(self.grid('1-1',1),1)
    self['animb'] = anim8.newAnimation(self.grid('2-2',1),1)
    self.title = {}
    self.title.sheet = love.graphics.newImage('Sprites/titlesheet.png')
    self.title.grid = anim8.newGrid(self.title.sheet:getWidth()/2,self.title.sheet:getHeight(),self.title.sheet:getWidth(),self.title.sheet:getHeight())
    self.title['anima'] = anim8.newAnimation(self.title.grid('1-1',1),1)
    self.title['animb'] = anim8.newAnimation(self.title.grid('2-2',1),1)
    self.title.x = love.graphics.getWidth()/(2*self.scale)
    self.title.y = 32
    self.state = "start"
    self.slope = 1
    self.above = 'a'
    self.below = 'b'
    self.cursor = {}
    self.cursor.position = 1
    self.cursor.maxposition = 2
    self.cursor.lastposition = self.cursor.position
    self.positionw = 65
    self.positionh = 18
    self.positionborder = 4
    self.positionbouncemult = 1.2
    self.positionreturnspd = 0.075
    self.positions = {}
    self.positions['1'] = {}
    self.positions['1'].x = (love.graphics.getWidth()/self.scale)/2 - 48
    self.positions['1'].y = 96
    self.positions['1'].w = self.positionw
    self.positions['1'].h = self.positionh
    self.positions['1'].text = 'Start'
    self.positions['2'] = {}
    self.positions['2'].x = (love.graphics.getWidth()/self.scale)/2 + 48
    self.positions['2'].y = 96
    self.positions['2'].w = self.positionw
    self.positions['2'].h = self.positionh
    self.positions['2'].text = 'Credits' 
    music.menu:play()
end

function menu:update(dt)
    
    if self.state == "start" then
        self.state = "main"
        sfx.select:play()
    end
    --self.title.anim:update(dt)
    self.cursor.lastposition = self.cursor.position
    if self.state == "main" then
        if inputs.rightjustpressed then
            self.cursor.position = self.cursor.position - 1
            if self.cursor.position < 1 then
                self.cursor.position = self.cursor.maxposition
            end
            sfx.move:stop()
            sfx.move:play()
        end

        if inputs.leftjustpressed then
            self.cursor.position = self.cursor.position + 1
            if self.cursor.position > self.cursor.maxposition then
                self.cursor.position = 1
            end
            sfx.move:stop()
            sfx.move:play()
        end
    end
    
    if self.state == "main" then
        if inputs.button1justpressed then
            sfx.select:stop()
            sfx.select:play()
            if self.cursor.position == 1 then
                music.sideb:stop()
                music.sideb:play()
                music.menu:stop()
                gs.state = "game"
            elseif self.cursor.position == 2 then
                self.state = "credits"
            end
        end
    elseif self.state == "credits" then
        if inputs.button1justpressed or inputs.button2justpressed then
            self.state = "main"
            sfx.select:stop()
            sfx.select:play()
        end
    end

    for i=1, table_size(self.positions) do
        if self.positions[tostring(i)].w > self.positionw then
            self.positions[tostring(i)].w = lerp(self.positions[tostring(i)].w,self.positionw,self.positionreturnspd,'down')
        end
        if self.positions[tostring(i)].h > self.positionh then
            self.positions[tostring(i)].h = lerp(self.positions[tostring(i)].h,self.positionh,self.positionreturnspd,'down')
        end
        if self.cursor.position ~= self.cursor.lastposition and i==self.cursor.position then
            self.positions[tostring(i)].w = self.positionw * self.positionbouncemult
            self.positions[tostring(i)].h = self.positionh * self.positionbouncemult
        end
    end

    self.slope = self.slope + 0.3 + math.abs(self.slope)/20
    if self.slope > 500 then
        self.slope = -500
        if self.above == 'a' then
            self.above = 'b'
            self.below = 'a'
        else
            self.above = 'a'
            self.below = 'b'
        end
    end
end

function menu:draw(side)
    love.graphics.push()
    love.graphics.scale(self.scale)
    self['anim'..side]:draw(self.sheet)
    if self.state == "credits" then
        if side == 'b' then
            love.graphics.setColor(24/255,20/255,37/255)
        else
            love.graphics.setColor(204/255,85/255,7/255)
        end
        love.graphics.rectangle('fill',(love.graphics.getWidth()/self.scale)/2 - 64, 96 - 12 + 5, 128, 24)
        if side == 'b' then
            love.graphics.setColor(0,0,0)
        else
            love.graphics.setColor(0,0,0)
        end
        love.graphics.rectangle('fill',(love.graphics.getWidth()/self.scale)/2 - 64 - self.positionborder, 96 - 12 + 5, self.positionborder, 24)
        love.graphics.rectangle('fill',(love.graphics.getWidth()/self.scale)/2 - 64 + 128, 96 - 12 + 5, self.positionborder, 24)
        love.graphics.rectangle('fill',(love.graphics.getWidth()/self.scale)/2 - 64, 96 - 12 + 5 - self.positionborder, 128, self.positionborder)
        love.graphics.rectangle('fill',(love.graphics.getWidth()/self.scale)/2 - 64, 96 - 12 + 5 + 24, 128, self.positionborder)
        if side == 'b' then
            love.graphics.setColor(228/255,59/255,68/255)
        else
            love.graphics.setColor(0/255,149/255,233/255)
        end
        love.graphics.printf('Back to main',0,96,love.graphics.getWidth()/self.scale,'center')
        love.graphics.setColor(0,0,0)
        love.graphics.printf('Greta - Concept Artist',(love.graphics.getWidth()/self.scale)/2 - 95, 7, 192, 'center')
        love.graphics.printf('Greta - Concept Artist',(love.graphics.getWidth()/self.scale)/2 - 95, 9, 192, 'center')
        love.graphics.printf('Greta - Concept Artist',(love.graphics.getWidth()/self.scale)/2 - 97, 7, 192, 'center')
        love.graphics.printf('Greta - Concept Artist',(love.graphics.getWidth()/self.scale)/2 - 97, 9, 192, 'center')
        love.graphics.printf('Soap - Sprite Artist',(love.graphics.getWidth()/self.scale)/2 - 95, 39, 192, 'center')
        love.graphics.printf('Soap - Sprite Artist',(love.graphics.getWidth()/self.scale)/2 - 95, 41, 192, 'center')
        love.graphics.printf('Soap - Sprite Artist',(love.graphics.getWidth()/self.scale)/2 - 97, 39, 192, 'center')
        love.graphics.printf('Soap - Sprite Artist',(love.graphics.getWidth()/self.scale)/2 - 97, 41, 192, 'center')
        love.graphics.printf('Aurora - Mostly everything else',(love.graphics.getWidth()/self.scale)/2 - 95, 55, 192, 'center')
        love.graphics.printf('Aurora - Mostly everything else',(love.graphics.getWidth()/self.scale)/2 - 95, 57, 192, 'center')
        love.graphics.printf('Aurora - Mostly everything else',(love.graphics.getWidth()/self.scale)/2 - 97, 55, 192, 'center')
        love.graphics.printf('Aurora - Mostly everything else',(love.graphics.getWidth()/self.scale)/2 - 97, 57, 192, 'center')
        love.graphics.setColor(1,1,1)
        love.graphics.printf('Greta - Concept Artist',(love.graphics.getWidth()/self.scale)/2 - 96, 8, 192, 'center')
        love.graphics.printf('Soap - Sprite Artist',(love.graphics.getWidth()/self.scale)/2 - 96, 40, 192, 'center')
        love.graphics.printf('Aurora - Mostly everything else',(love.graphics.getWidth()/self.scale)/2 - 96, 56, 192, 'center')
    elseif self.state == "main" then
        love.graphics.setColor(1,1,1)
        love.graphics.printf('Z to select',0,68,love.graphics.getWidth()/self.scale,'center')
        
        for i=1, table_size(self.positions) do
            if side == 'b' then
                love.graphics.setColor(24/255,20/255,37/255)
            else
                love.graphics.setColor(204/255,85/255,7/255)
            end
            love.graphics.rectangle('fill',self.positions[tostring(i)].x - self.positions[tostring(i)].w/2, self.positions[tostring(i)].y - self.positions[tostring(i)].h/2 + 5, self.positions[tostring(i)].w, self.positions[tostring(i)].h)
            if side == 'b' then
                love.graphics.setColor(0,0,0)
            else
                love.graphics.setColor(0,0,0)
            end
            love.graphics.rectangle('fill',self.positions[tostring(i)].x - self.positions[tostring(i)].w/2 - self.positionborder, self.positions[tostring(i)].y - self.positions[tostring(i)].h/2 + 5, self.positionborder, self.positions[tostring(i)].h)
            love.graphics.rectangle('fill',self.positions[tostring(i)].x - self.positions[tostring(i)].w/2 + self.positions[tostring(i)].w, self.positions[tostring(i)].y - self.positions[tostring(i)].h/2 + 5, self.positionborder, self.positions[tostring(i)].h)
            love.graphics.rectangle('fill',self.positions[tostring(i)].x - self.positions[tostring(i)].w/2, self.positions[tostring(i)].y - self.positions[tostring(i)].h/2 + 5 - self.positionborder, self.positions[tostring(i)].w, self.positionborder)
            love.graphics.rectangle('fill',self.positions[tostring(i)].x - self.positions[tostring(i)].w/2, self.positions[tostring(i)].y - self.positions[tostring(i)].h/2 + 5 + self.positions[tostring(i)].h, self.positions[tostring(i)].w, self.positionborder)
        end
        love.graphics.setColor(1,1,1)
        for i=1, table_size(self.positions) do
            if i==self.cursor.position then
                if side == 'b' then
                    love.graphics.setColor(228/255,59/255,68/255)
                else
                    love.graphics.setColor(0/255,149/255,233/255)
                end
            else
                love.graphics.setColor(1,1,1)
            end
            love.graphics.printf(self.positions[tostring(i)].text,self.positions[tostring(i)].x - (love.graphics.getWidth()/self.scale)/2,self.positions[tostring(i)].y,love.graphics.getWidth()/self.scale,'center')
        end
        love.graphics.setColor(1,1,1)
        self.title['anim'..side]:draw(self.title.sheet,self.title.x,self.title.y,0,1,1,self.title.sheet:getWidth()/4,self.title.sheet:getHeight()/2)
    end
    love.graphics.setColor(1,1,1)
    love.graphics.pop()
end

pausemenu = {}

function pausemenu:load()
    
end

function pausemenu:update(dt)
    
end

function pausemenu:draw()
    
end
