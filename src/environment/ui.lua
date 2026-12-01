ui = {}
ui.numbers = {}

function ui:load()
    ui.numbers.fonts = {}
    ui.numbers.active = {}
    ui.numbers:addfont("battle","Sprites/numberssheet.png",7,9,0) 
    ui:loadgame()
end

function ui:update(dt)
    self.numbers:update(dt)
    if ui.tutorial.active then
        if ui.tutorial.left <= 0 then
            ui.tutorial.left = 3
            ui.tutorial.level = ui.tutorial.level + 1
            if ui.tutorial.level > 6 then
                ui.tutorial.active = false
            elseif ui.tutorial.level >= 4 then
                ui.tutorial.left = 5
            end
        elseif ui.tutorial.level == 0 or ui.tutorial.level >= 4 then
            ui.tutorial.left = ui.tutorial.left - gs.dt
        end
    end 
    if self.shownscore ~= player.score then
        if self.shownscore > player.score then
            self.shownscore = player.score
        elseif not self.shouldscoreadd then
            self.shouldscoreadd = true
            self.scoreaddstart = self.shownscore
            self.scoreadd = 0
            self.currentscoreaddduration = self.scoreaddduration
        elseif self.currentscoreaddduration > 0 then
            if self.currentscoresoundduration > 0 then
                self.currentscoresoundduration = math.max(self.currentscoresoundduration - dt,0)
            else
                self.currentscoresoundduration = self.scoresoundduration
                sfx.score:stop()
                sfx.score:play()
            end
            self.scorespd = math.ceil(math.abs(player.score-self.shownscore)/(math.log(math.abs(player.score-self.shownscore))*20))
            if self.scorespd + self.shownscore < player.score then
                --self.scorespd = self.scorespd * 2
            end
            self.scorespd = self.scorespd * 3
            self.currentscoreaddduration = math.max(self.currentscoreaddduration - dt, 0)
            if self.scoreadd < player.score - self.scoreaddstart then
                self.scoreadd = math.min(self.scoreadd + self.scorespd, player.score - self.scoreaddstart)
                --self.scoreadd = player.score - self.scoreaddstart
                self.currentscoreaddduration = self.scoreaddduration
            end
            --self.numbers:addnum('+'..self.scoreadd,'battle',((love.graphics.getWidth()/2)/self.scale-15+((#('+'..self.scoreadd))*7/2)),13,120,1,1,1)
        else
            if self.currentscoresoundduration > 0 then
                self.currentscoresoundduration = math.max(self.currentscoresoundduration - dt,0)
            else
                self.currentscoresoundduration = self.scoresoundduration
                sfx.score:stop()
                sfx.score:play()
            end
            if self.currentscoreaddduration > 0 then
                self.numbers:addnum('+'..self.scoreadd,'battle',((love.graphics.getWidth()/2)/self.scale-15+((#('+'..self.scoreadd))*7/2)),13,120,1,1,1)
            
            else
                self.scorespd = math.ceil(math.abs(player.score-self.shownscore)/(math.log(math.abs(player.score-self.shownscore))*20))
                if self.shownscore > player.score then
                    self.shownscore = math.max(self.shownscore - self.scorespd, player.score)
                else
                    self.shownscore = math.min(self.shownscore + self.scorespd, player.score)
                    self.scoreadd = math.max(self.scoreadd - self.scorespd, 0)
                end
                --self.numbers:addnum('+'..self.scoreadd,'battle',((love.graphics.getWidth()/2)/self.scale-15+((#('+'..self.scoreadd))*7/2)),13,120,1,1,1)
                if self.shownscore == player.score then
                    self.scoreadd = 0
                    self.scoreaddstart = player.score
                    self.shouldscoreadd = false
                    --self.numbers:addnum('+'..self.scoreadd,'battle',((love.graphics.getWidth()/2)/self.scale-15+((#('+'..self.scoreadd))*7/2)),13,2,1,1,1)
                elseif self.scoreadd == 0 then
                    self.scoreadd = player.score - self.shownscore
                end
            end
        end
    end
end

function ui:draw(side)
    self.numbers:draw(side)
end

function ui:draw_nocamera()
    love.graphics.setColor(0,0,0)
    love.graphics.rectangle('fill',1,1,42,3)
    love.graphics.setColor(1,0,1)
    love.graphics.rectangle('fill',2,2,clamp(player.charge/2.5,0,40),1)
    if ui.tutorial.active then
        love.graphics.setColor(1,1,1)
        if ui.tutorial.level == 6 then
            love.graphics.printf('Try to get as high a score as possible, and have fun!',0,48,love.graphics.getWidth()/gs.scale,'center')
        elseif ui.tutorial.level == 5 then
            love.graphics.printf('Be careful though, as if an enemy gets to you the bar will drain',0,48,love.graphics.getWidth()/gs.scale,'center')
        elseif ui.tutorial.level == 4 then
            love.graphics.printf('Press Shift when the bar in the top left fills to transform',0,48,love.graphics.getWidth()/gs.scale,'center')
        elseif ui.tutorial.level == 3 then
            love.graphics.printf('C or L to attack',0,48,love.graphics.getWidth()/gs.scale,'center')
        elseif ui.tutorial.level == 2 then
            love.graphics.printf('X or K to dash',0,48,love.graphics.getWidth()/gs.scale,'center')
        elseif ui.tutorial.level == 1 then
            love.graphics.printf('Z or J to jump',0,48,love.graphics.getWidth()/gs.scale,'center')
        else
            love.graphics.printf('Use WASD or Arrows to move',0,48,love.graphics.getWidth()/gs.scale,'center')
        end
    end
    if player.combo > 5 then
        love.graphics.setColor(247/255,118/255,34/255,player.combodelaycurrent/(player.combodelay*2))
        love.graphics.printf('Combo '..tostring(player.combo)..'!',47,27,128,'left')
        love.graphics.printf('Combo '..tostring(player.combo)..'!',47,29,128,'left')
        love.graphics.printf('Combo '..tostring(player.combo)..'!',49,27,128,'left')
        love.graphics.printf('Combo '..tostring(player.combo)..'!',49,29,128,'left')
        love.graphics.setColor(24/255,20/255,37/255,player.combodelaycurrent/player.combodelay)
        love.graphics.printf('Combo '..tostring(player.combo)..'!',48,28,128,'left')
    end
    love.graphics.setColor(24/255,20/255,37/255)
    love.graphics.printf('Score:'..tostring(self.shownscore),63,1,128,'right')
    love.graphics.printf('Score:'..tostring(self.shownscore),63,3,128,'right')
    love.graphics.printf('Score:'..tostring(self.shownscore),65,1,128,'right')
    love.graphics.printf('Score:'..tostring(self.shownscore),65,3,128,'right')
    love.graphics.setColor(247/255,118/255,34/255)
    love.graphics.printf('Score:'..tostring(self.shownscore),64,2,128,'right')
    if self.scoreadd > 0 then
        love.graphics.setColor(24/255,20/255,37/255)
        love.graphics.printf('+'..self.scoreadd,63,14,128,'right')
        love.graphics.printf('+'..self.scoreadd,63,16,128,'right')
        love.graphics.printf('+'..self.scoreadd,65,14,128,'right')
        love.graphics.printf('+'..self.scoreadd,65,16,128,'right')
        love.graphics.setColor(247/255,118/255,34/255)
        love.graphics.printf('+'..self.scoreadd,64,15,128,'right')
    end
    if player.wholestate == 'super' then
        love.graphics.setColor(247/255,118/255,34/255)
        love.graphics.printf('x'..tostring(math.floor(player.damagemult*100)/100).."damage x"..tostring(math.floor(player.scoremult*100)/100).."score",-1,41,192,'center')
        love.graphics.printf('x'..tostring(math.floor(player.damagemult*100)/100).."damage x"..tostring(math.floor(player.scoremult*100)/100).."score",-1,43,192,'center')
        love.graphics.printf('x'..tostring(math.floor(player.damagemult*100)/100).."damage x"..tostring(math.floor(player.scoremult*100)/100).."score",1,41,192,'center')
        love.graphics.printf('x'..tostring(math.floor(player.damagemult*100)/100).."damage x"..tostring(math.floor(player.scoremult*100)/100).."score",1,43,192,'center')
        love.graphics.setColor(24/255,20/255,37/255)
        love.graphics.printf('x'..tostring(math.floor(player.damagemult*100)/100).."damage x"..tostring(math.floor(player.scoremult*100)/100).."score",0,42,192,'center')
    end
end

function ui:loadgame()
    ui.tutorial = {}
    ui.tutorial.level = 0
    ui.tutorial.left = 5
    ui.tutorial.active = true
    self.shownscore = 0
    self.scorespd = 7
    self.scoresoundduration = 0.1
    self.currentscoresoundduration = 0
    self.scoreadd = 0
    self.scoreaddstart = 0
    self.shouldscoreadd = false
    self.scoreaddduration = 1
    self.currentscoreaddduration = 0
end

function ui.numbers:update(dt)
    for i, num in pairs(self.active) do
        num.a = num.a-num.decay*dt
        if num.a <= 0 then
            table.remove(self.active,i)
        end
    end
end

function ui.numbers:draw(side)
    for i, num in pairs(self.active) do
        local numlength = #tostring(num.num)
        local numinterval = self.fonts[num.typ.."w"] + self.fonts[num.typ.."space"]
        love.graphics.setColor(num['r'..side],num['g'..side],num['b'..side],num.a)
        for i=1, numlength, 1 do
            self.fonts[num.typ..string.sub(tostring(num.num),i,i)]:draw(self.fonts[num.typ.."sheet"],num.x-(numinterval*numlength/2)+numinterval*i-1,num.y+self.fonts[num.typ.."h"]/2,0,1,1,self.fonts[num.typ.."w"]/2,self.fonts[num.typ.."h"]/2)
        end
    end
    love.graphics.setColor(1,1,1,1)
end

function ui.numbers:addfont(name,sheet,w,h,space)
    self.fonts[name.."sheet"] = love.graphics.newImage(sheet)
    self.fonts[name.."w"] = w
    self.fonts[name.."h"] = h
    self.fonts[name.."space"] = space
    self.fonts[name.."grid"] = anim8.newGrid(w,h,self.fonts[name.."sheet"]:getWidth(),self.fonts[name.."sheet"]:getHeight())
    self.fonts[name.."0"] = anim8.newAnimation(self.fonts[name.."grid"]('1-1',1),10)
    self.fonts[name.."1"] = anim8.newAnimation(self.fonts[name.."grid"]('2-2',1),1)
    self.fonts[name.."2"] = anim8.newAnimation(self.fonts[name.."grid"]('3-3',1),2)
    self.fonts[name.."3"] = anim8.newAnimation(self.fonts[name.."grid"]('4-4',1),3)
    self.fonts[name.."4"] = anim8.newAnimation(self.fonts[name.."grid"]('5-5',1),4)
    self.fonts[name.."5"] = anim8.newAnimation(self.fonts[name.."grid"]('6-6',1),5)
    self.fonts[name.."6"] = anim8.newAnimation(self.fonts[name.."grid"]('7-7',1),6)
    self.fonts[name.."7"] = anim8.newAnimation(self.fonts[name.."grid"]('8-8',1),7)
    self.fonts[name.."8"] = anim8.newAnimation(self.fonts[name.."grid"]('9-9',1),8)
    self.fonts[name.."9"] = anim8.newAnimation(self.fonts[name.."grid"]('10-10',1),9)
end

function ui.numbers:add(num,typ,x,y,decay,ra,ga,ba,rb,gb,bb)
    local num = {num=num,typ=typ,x=x,y=y,decay=decay,a=1}
    num['ra'] = ra
    num['ga'] = ga
    num['ba'] = ba
    num['rb'] = rb
    num['gb'] = gb
    num['bb'] = bb
    table.insert(self.active,num)
end