function utilities_load()
    debug = false
end

function booltostring(n)
    if n then
        return("true")
    else
        return("false")
    end
end

function clamp(n,min,max)
    return math.max(min,math.min(n,max))
end

function xor(a,b)
    local n = false
    if a or b then
        n = true
    end
    if a and b then
        n = false
    end
    return(n)
end

function axis(pos,neg)
    if xor(pos,neg) then
        if pos then
            return(1)
        else
            return(-1)
        end
    else
        return(0)
    end
end

function getinputdirection(alwaysreturn)
    local horizontal = {'left', '', 'right'}
    local vertical = {'down', '', 'up'}
    local haxis = axis(inputs.right,inputs.left)
    local vaxis = axis(inputs.up,inputs.down)
    if alwaysreturn and haxis == 0 and vaxis == 0 then
        return(inputs.hlast)
    else
        return(vertical[vaxis+2]..horizontal[haxis+2])
    end
end

function sgn(n)
   if n > 0 then
        return(1)
   elseif n < 0 then
        return(-1)
   else
    return(0)
   end       
end

function lerp(n1,n2,per)
    local dis = math.abs(n1-n2)
    local percent = clamp(per,0,1)
    if n1 == n2 then
        return(n2)
    elseif n2 > n1 then
        local _return = math.min((n1 + dis * percent),n2)
        if _return >= n2 - 1 then
            _return = n2
        end
        return(_return)
    elseif n2 < n1 then
        local _return = math.max((n1 - dis * percent),n2)
        if _return <= n2 - 1 then
            _return = n2
        end
        return(_return)
    else
        return("error")
    end
end

function table_size(table)
    local size = 0
    for i, v in pairs(table) do
        size = size + 1
    end
    return(size)
end