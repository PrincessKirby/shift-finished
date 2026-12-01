shaders = {}

function shaders:load()
    self.radius = 30
    self.radiuscurrent = 0
    self.radiustime = 0
    self.side = 'b'
    self.notside = 'a'
    self.switching = false
    self.switchduration = 24
    self.currentswitchduration = 0
    self.radiusinitial = 4
    self.switchspeed = 6
    
    local shader_code = [[
    
    extern vec2 screen;

    extern vec2 cam;

    extern int scale;

    extern vec2 player_coords;

    extern float radius;
    

    vec4 effect(vec4 color, Image image, vec2 uvs, vec2 screen_coords){
        vec4 pixel = Texel(image, uvs);
    
        vec2 norm_screen = (screen_coords + cam) / screen;
        vec3 diffuse = vec3(0);

        if (length((screen_coords + cam) - player_coords * scale) < radius * scale) {
        return pixel * color;
        }
        return vec4(0,0,0,0);
    }
    ]]
    self.circle = love.graphics.newShader(shader_code)
    shader_code = [[
    
    extern vec2 screen;

    extern vec2 cam;

    extern int scale;

    extern vec2 player_coords;

    extern float radius;
    

    vec4 effect(vec4 color, Image image, vec2 uvs, vec2 screen_coords){
        vec4 pixel = Texel(image, uvs);
    
        vec2 norm_screen = (screen_coords + cam) / screen;
        vec3 diffuse = vec3(0);

        if (length((screen_coords + cam) - player_coords * scale) > radius * scale) {
        return pixel * color;
        }
        return vec4(0,0,0,0);
    }
    ]]
    self.nocircle = love.graphics.newShader(shader_code)
    shader_code = [[
    
    extern vec2 screen;

    extern float slope;
    

    vec4 effect(vec4 color, Image image, vec2 uvs, vec2 screen_coords){
        vec4 pixel = Texel(image, uvs);
    
        vec2 norm_screen = (screen_coords) / screen;
        vec3 diffuse = vec3(0);

        if (screen_coords.y <= slope * (screen_coords.x - screen.x/2) + screen.y/2) {
        return pixel * color;
        }
        return vec4(0,0,0,0);
    }
    ]]
    self.aboveline = love.graphics.newShader(shader_code)
    shader_code = [[
    
    extern vec2 screen;

    extern float slope;
    

    vec4 effect(vec4 color, Image image, vec2 uvs, vec2 screen_coords){
        vec4 pixel = Texel(image, uvs);
    
        vec2 norm_screen = (screen_coords) / screen;
        vec3 diffuse = vec3(0);

        if (screen_coords.y > slope * (screen_coords.x - screen.x/2) + screen.y/2) {
        return pixel * color;
        }
        return vec4(0,0,0,0);
    }
    ]]
    self.belowline = love.graphics.newShader(shader_code)
end

function shaders:update(dt)
    --self.radiustime = self.radiustime + dt
    --self.radiuscurrent = self.radius + 30*math.sin(self.radiustime)
    if self.switching then
        self.currentswitchduration = math.max(self.currentswitchduration - 1, 0)
        self.radius = self.radius + self.switchspeed
        if self.currentswitchduration <= 0 then
            self.switching = false
        end
    end

    if debug and inputs.button2 and inputs.button3justpressed then
        if self.side == 'b' then 
            self:switch('a')
        else 
            self:switch('b')
        end
    end

    if debug and inputs.button2 and inputs.button1justpressed then
        self:switch('a')
    end

    self.circle:send("cam", {
        cam.x - love.graphics.getWidth()/2,
        cam.y - love.graphics.getHeight()/2
    })
    self.circle:send("scale", gs.scale)
    self.circle:send("player_coords",{
        player.x,
        player.y 
    })
    self.circle:send("screen",{
        love.graphics.getWidth(),
        love.graphics.getHeight() 
    })
    self.circle:send("radius",self.radius)
    self.nocircle:send("cam", {
        cam.x - love.graphics.getWidth()/2,
        cam.y - love.graphics.getHeight()/2
    })
    self.nocircle:send("scale", gs.scale)
    self.nocircle:send("player_coords",{
        player.x,
        player.y 
    })
    self.nocircle:send("screen",{
        love.graphics.getWidth(),
        love.graphics.getHeight() 
    })
    self.nocircle:send("radius",self.radius)
    self.aboveline:send("slope", menu.slope)
    self.aboveline:send("screen",{
        love.graphics.getWidth(),
        love.graphics.getHeight() 
    })
    self.belowline:send("slope", menu.slope)
    self.belowline:send("screen",{
        love.graphics.getWidth(),
        love.graphics.getHeight() 
    })
end

function shaders:switch(side)
    self.switching = true
    self.currentswitchduration = self.switchduration
    self.radius = self.radiusinitial
    if side == 'a' then
        self.side = 'a'
        self.notside = 'b'
    else
        self.side = 'b'
        self.notside = 'a'
    end
end