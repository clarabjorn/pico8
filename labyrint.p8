Fane 0:
function _init()
 player={
  x=0,
  y=24,
  h=0,
  b=0,
  s=1,
  on_floor=true,
  wall_right=false,
  wall_left=false,
  on_roof=true
 }
end

function _update()
 if btn(⬅️) then
  player.x-=1
 elseif btn(➡️) then
  player.x+=1
 end
 if btn(⬆️) then
  player.y-=1
 elseif btn(⬇️) then
  player.y+=1
 end
end

function _draw()
 cls()
 map()
 spr(player.s,player.x,player.y)
end


Fane 1:
--map collision
function hit_floor(o)
 for a =0,o.b,o.b/2 do
  local mx = flr((o.x+a)/8)
  local my = flr((o.y+8)/8)
  local s = mget(mx,my)
  if fget(s, 0) then
   return true
  end
 end
 return false
end

function hit_roof(o)
 for a =0,o.b,o.b/2 do
  local mx = flr((o.x+a)/8)
  local my = flr((o.y)/8)
  local s = mget(mx,my)
  if fget(s, 0) then
   return true
  end
 end
 return false
end

function hit_wall(o)
 if o.dx <0 then
  for a =0,o.h,o.h do
   local mx = flr ((o.x)/8)
   local my = flr ((o.y+a)/8)
   local s = mget(mx,my)
   if fget(s, 0) then
    return true
   end
  end
  else
  for a =0,o.h,o.h do
   local mx = flr ((o.x+o.b)/8)
   local my = flr ((o.y+a)/8)
   local s = mget(mx,my)
   if fget(s, 0) then
    return true
   end
  end
  end
 return false
end
function floor_check(o) 
  o.on_floor = hit_floor(o)
end

function roof_check(o)
 o.on_roof = hit_roof(o)
end
 
function wall_check(o)
 if o.dx <0 then
  o.wall_right=false
  o.wall_left=hit_wall(o)
 else
  o.wall_left=false
  o.wall_right=hit_wall(o)
 end
 if hit_coin(o) then
 	collect_coin(o)
 end
end


Fane 2:
--collision
function collision(a,b)
	if b.x > a.x + a.b then
		return false
	elseif b.y >a.y+a.h then
	 return false
	elseif a.x>b.x+b.b then
  return false
 elseif a.y>b.y+b.h then
  return false
	end
	return true
end
