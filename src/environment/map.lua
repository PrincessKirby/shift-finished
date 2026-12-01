map = {}

function map:load()
    self.platform1 = world:newRectangleCollider(0,100,192*4,28)
    self.platform2 = world:newRectangleCollider(-32,0,32,128)
    self.platform3 = world:newRectangleCollider(192*4,0,32,128)
    self.platform4 = world:newRectangleCollider(-32,-32,64+192*4,32)
    self.platform1:setType("static")
    self.platform1:setCollisionClass("platform")
    self.platform2:setType("static")
    self.platform2:setCollisionClass("platform")
    self.platform3:setType("static")
    self.platform3:setCollisionClass("platform")
    self.platform4:setType("static")
    self.platform4:setCollisionClass("platform")
    self.sheet = love.graphics.newImage('Sprites/background.png')
    self.grid = anim8.newGrid(self.sheet:getWidth()/3,self.sheet:getHeight(),self.sheet:getWidth(),self.sheet:getHeight())
    self['animb'] = anim8.newAnimation(self.grid('1-1', 1), 1)
    self['anima'] = anim8.newAnimation(self.grid('2-2', 1), 1)
end

function map:draw(side)
    for i=0, 3 do 
        self['anim'..side]:draw(self.sheet,i*self.sheet:getWidth()/3,0)
    end
end