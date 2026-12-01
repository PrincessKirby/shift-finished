load = {}

function load:all()
    gs = {}
    gs.scale = 6
    gs.dt = 1/60
    gs.state = "menu"
    gs.font = love.graphics.newFont('Sprites/BULKYPIX.TTF')
    gs.font:setFilter("nearest")
    love.graphics.setFont(gs.font)
    love.graphics.setDefaultFilter("nearest","nearest")
    load:functions()
end

function load:functions()
    sounds:load()
    menu:load()
    ui:load()
    load:game()
end

function load:game()
    player:load()
    map:load()
    enemy:load()
    shaders:load()
    cameracontrol:load()
    ui:loadgame()
end