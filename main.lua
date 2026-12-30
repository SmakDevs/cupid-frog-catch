-- Score
score = 0
-- Flies
flies = {}
flyTimer = 0
-- Frog Animation
frogEating = false
eatTimer = 0
-- Background Animation
backgroundTimer = 0
currentBackground = 1

function love.load() ---------------------------------------
  love.window.setMode(800,600)
  frogX = 400
  frogY = 300
  frogSpeed = 250
  -- Sprites
  background = love.graphics.newImage("sprites/backgroundfrog.png")
  background1 = love.graphics.newImage("sprites/backgroundfrog2.png")
  frog = love.graphics.newImage("sprites/frog.png")
  frogEat = love.graphics.newImage("sprites/frogeat.png")
  fly1 = love.graphics.newImage("sprites/FlyNormal.png")
  fly2 = love.graphics.newImage("sprites/FlyGood.png")
  fly3 = love.graphics.newImage("sprites/FlyGolden.png")
end

function love.draw() --------------------------------------
  love.graphics.clear(1,1,1)
  -- Background
  love.graphics.setColor(1,1,1)
  if currentBackground == 1 then
    love.graphics.draw(background,0,0,0,0.5,0.5)
  else
    love.graphics.draw(background1,0,0,0,0.5,0.5)
  end
  -- Frog and Frog Eat
  if frogEating then
    love.graphics.draw(
      frogEat,
      frogX - frogEat:getWidth() * 0.25,
      frogY - frogEat:getHeight() * 0.25,
      0,
      0.5,
      0.5
    )
  else
    love.graphics.draw(
      frog,
      frogX - frog:getWidth() * 0.25,
      frogY - frog:getHeight() * 0.25,
      0,
      0.5,
      0.5
    )
  end
  -- Flies
  for i,fly in ipairs(flies) do
    love.graphics.draw(
      fly.image,
      fly.x,
      fly.y,
      0,
      0.15,
      0.15
    )
  end
  -- Score
  love.graphics.setColor(0,0,0)
  love.graphics.print("Score: " .. score,20,20,0,2,2)
  love.graphics.setColor(1,1,1)
end

function love.update(dt) --------------------------------------
  -- Frog and Eating
  if frogEating then
    eatTimer = eatTimer - dt
  -- Catch Flies
    for i = #flies,1,-1 do
      local fly = flies[i]
      if fly.x > frogX - 50 and
        fly.x < frogX + 50 and
        fly.y > frogY - 220 and
        fly.y < frogY - 100 then
        score = score + fly.points
        table.remove(flies,i)
      end
    end
    if eatTimer <= 0 then
      frogEating = false
    end
  end
  -- Background Animation
  backgroundTimer = backgroundTimer + dt
  if backgroundTimer >= 1 then
    backgroundTimer = 0
    if currentBackground == 1 then
      currentBackground = 2
    else
      currentBackground = 1
    end
  end
  -- Fly Spawn
  flyTimer = flyTimer + dt
  if flyTimer >= 3 then
    if #flies < 3 then
      spawnFly()
    end
    flyTimer = 0
  end
  -- Fly Movement
  for i, fly in ipairs(flies) do
    fly.x = fly.x - fly.speed * dt
  end
  -- Disappear Flies
  for i = #flies, 1, -1 do
    if flies[i].x < -100 or flies[i].x > 900 then
      table.remove(flies,i)
    end
  end
end

function spawnFly() -----------------------------------------
  -- Fly Spawn and Points
  local flyType = love.math.random(1,3)
  local fly = {}
  fly.y = love.math.random(80,130)
  if flyType == 1 then
    fly.image = fly1
    fly.speed = 150
    fly.points = 1
  elseif flyType == 2 then
    fly.image = fly2
    fly.speed = 260
    fly.points = 3
  else
    fly.image = fly3
    fly.speed = 330
    fly.points = 5
  end
  fly.x = 850
  table.insert(flies,fly)
end

function love.keypressed(key) -----------------------------------
  if key == "space" then
    frogEating = true
    eatTimer = 0.2
  end
end
