draw = {}

function draw:all()
    love.graphics.setColor(1,1,1)
    love.graphics.setShader()
    if gs.state == "menu" then
        love.graphics.setShader(shaders.aboveline)
        menu:draw(menu.above)
        love.graphics.setShader(shaders.belowline)
        menu:draw(menu.below)
    else
        self:allgame()
    end

    if debug then
        love.graphics.setShader()
        self:debug()
    end
end

function draw:allgame()
    love.graphics.push()
    cam:attach()
        love.graphics.scale(gs.scale)
        if shaders.switching then
            love.graphics.setShader(shaders.circle)
            draw:game(shaders.side)
            love.graphics.setShader(shaders.nocircle)
            draw:game(shaders.notside)
        else
            draw:game(shaders.side)
        end
    cam:detach()
    love.graphics.scale(gs.scale)
    love.graphics.setShader()
    ui:draw_nocamera()
    love.graphics.pop()
end

function draw:game(side)
    map:draw(side)
    enemy:draw(side)
    player:draw(side)
    ui:draw(side)
end

function draw:debug()
    love.graphics.print(player.squish.currentamplitude)
    love.graphics.print(getinputdirection(),0,12)
    love.graphics.print(getinputdirection(true),0,24)
    love.graphics.print(booltostring(player.attack.ing).." "..booltostring(player.attack.ed),0,36)
    for i, enem in pairs(enemy.enemies) do
        love.graphics.print(tostring(math.atan2(enem.y - player.y, enem.x - player.x)/math.pi).."    "..tostring(math.sqrt((enem.x - player.x)^2 + (enem.y - player.y)^2)).."    "..tostring(enem.dx).."    "..tostring(enem.dy),0,36+i*12)
    end
    love.graphics.print(booltostring(player.attack.ing).." "..booltostring(player.attack.ed),(player.x-6)*gs.scale,(player.y-8)*gs.scale)
    love.graphics.print(shaders.radiuscurrent,128,0)
    love.graphics.print(tostring(cam.x).." "..tostring(player.x*gs.scale).." "..tostring(cam.y).." "..tostring(player.x).." "..tostring((player.x*gs.scale) - cam.x),256,0)
    love.graphics.print(tostring(enemy.wave).." "..tostring(enemy.currentspawnduration).." "..tostring(enemy.spawnspeed*enemy.spawnspeedmultiplier^enemy.wave).." "..tostring(math.floor(enemy.tonextwave*(enemy.tonextwavemultiplier)^enemy.wave)).." "..tostring(math.min(math.floor(enemy.maxenemies*(enemy.enemyamountmultiplier)^enemy.wave),enemy.maxmaxenemies)).." "..tostring(50*(enemy.hpmultiplier)^enemy.wave),256,12)
end