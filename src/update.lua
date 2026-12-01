update = {}

function update:all(dt)
    if gs.state == "menu" then
        menu:update(dt)
        shaders:update(dt)
    else
        update:game(dt)
    end
end

function update:game(dt)
    player:update(dt)
    enemy:update(dt)
    cameracontrol:update(dt)
    shaders:update(dt)
    ui:update(dt)
end