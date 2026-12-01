cameracontrol = {}

function cameracontrol:load()
    self.xmin = love.graphics.getWidth()/2
    self.xmax = love.graphics.getWidth()*7/2
    self.ymin = love.graphics.getHeight()/2
    self.ymax = love.graphics.getHeight()/2
    self.debugx = 0
    self.debugy = 0
    self.x = 0
    self.y = 0
end

function cameracontrol:update(dt)
    self.x = lerp(self.x,player.x*gs.scale,0.1)
    self.x = clamp(self.x,self.xmin,self.xmax)
    self.y = lerp(self.y,player.y*gs.scale,0.1)
    self.y = clamp(self.y,self.ymin,self.ymax)
    cam.x = clamp(self.x,self.xmin,self.xmax) + self.debugx
    cam.y = clamp(self.y,self.ymin,self.ymax) + self.debugy
    if debug and inputs.cheat then
        self.debugx = self.debugx + axis(inputs.right,inputs.left)
        self.debugy = self.debugy + axis(inputs.down,inputs.up)
    end
    --cam.x = cam.x + 200*axis(inputs.button3,inputs.button1)
    --cam.y = clamp(self.ymin,player.y*gs.scale,self.ymax)
    --cam.x, cam.y = 600 + 300*axis(inputs.right,inputs.left), 600 + 300*axis(inputs.down,inputs.up)
end