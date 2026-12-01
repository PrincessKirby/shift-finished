-- alt + L to run the project

function love.load()

    math.randomseed(os.time())

    require_all()
    libraries_load()
    utilities_load()
    inputs:load()
    load:all()
end

function require_all()
    require('inputs')
    require('utilities')
    require('libraries')
    require('Sounds/sounds')
    require('src/load')
    require('src/update')
    require('src/draw')
    require('src/menu')
    require('src/characters/player')
    require('src/characters/enemies')
    require('src/environment/map')
    require('src/environment/shaders')
    require('src/environment/camera')
    require('src/environment/ui')
end

function love.update(dt)
    inputs:update()
    update:all(dt)
end

function love.draw()
    draw:all()
end

function love.keypressed(key)
    if key == "0" then
        --debug = not debug
    end
end