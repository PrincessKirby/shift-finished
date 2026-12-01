function libraries_load()
    anim8 = require 'Libraries/anim8'
    camera = require 'Libraries/camera'
    cam = camera()
    world_load()
    show = require 'Libraries/show'
    require("Libraries/TSerial")
end

function world_load()
    wf = require 'Libraries/windfield'
    world = wf.newWorld(0,0)
    world:addCollisionClass('player')
    world:addCollisionClass('platform')
    world:addCollisionClass('enemy', {ignores = {'player', 'enemy'}})
    world:addCollisionClass('playerattack', {ignores = {'player', 'enemy', 'playerattack'}})
end