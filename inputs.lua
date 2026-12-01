inputs = {}
buttons = {}

function inputs:load()
    self.hlast = "right"
    self.vlast = "up"
    add_button("right",{"right","d"}) 
    add_button("left",{"left","a"})
    add_button("up",{"up","w"})
    add_button("down",{"down","s"})
    add_button("button1",{"z","j"})
    add_button("button2",{"x","k"})
    add_button("button3",{"c","l"})
    add_button("button4",{"lshift","rshift"})
    add_button("cheat",{"q"})
end

function inputs:update()
    for i, button in pairs(buttons) do
    
        if inputs[button.name] then
            inputs[button.name.."prevframe"] = true
        else
            inputs[button.name.."prevframe"] = false
        end

        local inputdown = false
        for v, _ in pairs(button.keys) do
            if love.keyboard.isDown(_) then
                inputdown = true
            end
        end

        inputs[button.name] = inputdown

        if inputs[button.name] and not inputs[button.name.."prevframe"] then
            inputs[button.name.."justpressed"] = true
        else
            inputs[button.name.."justpressed"] = false
        end
    end

    if xor(self.left,self.right) then
        if self.right then
            self.hlast = "right"
        else
            self.hlast = "left"
        end
    end
    if xor(self.down,self.up) then
        if self.up then
            self.vlast = "up"
        else
            self.vlast = "down"
        end
    end
end

function add_button(name,keys)
    local button = {name = name, keys = keys}
    table.insert(buttons, button)
end