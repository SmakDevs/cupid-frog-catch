-- Game State and Timer end
gameState = "menu"
gameTimer = 30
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
  Playmenu = love.graphics.newImage("sprites/playfrog.png")
  frog = love.graphics.newImage("sprites/frog.png")
  frogEat = love.graphics.newImage("sprites/frogeat.png")
  fly1 = love.graphics.newImage("sprites/FlyNormal.png")
  fly2 = love.graphics.newImage("sprites/FlyGood.png")
  fly3 = love.graphics.newImage("sprites/FlyGolden.png")
  font = love.graphics.newFont("RubikBubbles-Regular.ttf", 58)
  font1 = love.graphics.newFont("RubikBubbles-Regular.ttf", 15)
  music = love.audio.newSource("background.mp3", "stream")
  music:setLooping(true)
  music:setVolume(0.3)
  music:play()
end

function love.draw() --------------------------------------
  -- Main Menu
  if gameState == "menu" then
    love.graphics.setColor(1,1,1)
    love.graphics.draw(Playmenu,0,0,0,0.5,0.5)
    return
  end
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
  love.graphics.setFont(font1)
  love.graphics.setColor(1,1,1)
  love.graphics.print("Score: " .. score,20,20,0,2,2)
  love.graphics.setColor(1,1,1)
  -- Timer
  love.graphics.setColor(1,1,1)
  love.graphics.print("Time: " .. math.ceil(gameTimer),350,20,0,2,2)
  love.graphics.setColor(1,1,1)
  -- Game Over
  if gameTimer == 0 and gameState == "gameover" then
    love.graphics.setColor(0,0,0,0.7)
    love.graphics.rectangle("fill",0,0,800,600)
    love.graphics.setColor(1,1,1)
    love.graphics.setFont(font)
    love.graphics.printf("TIME'S UP",0,200,800,"center")
    love.graphics.setFont(font1)
    love.graphics.printf("Final Score: " .. score,0,270,800,"center")
    love.graphics.printf("Press R to Restart",0,350,800,"center")
  end
end

function love.update(dt) --------------------------------------
  -- Game Timer
  if gameState == "playing" then
    gameTimer = gameTimer - dt
    if gameTimer <= 0 then
      gameTimer = 0
      gameState = "gameover"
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
  if gameState == "playing" then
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
    -- Fly Spawn
    flyTimer = flyTimer + dt
    if flyTimer >= 1 then
      if #flies < 9 then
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
end

function spawnFly() -----------------------------------------
  -- Fly Spawn and Points
  local flyType = love.math.random(1,3)
  local fly = {}
  fly.y = love.math.random(80,130)
  if flyType == 1 then
    fly.image = fly1
    fly.speed = 380
    fly.points = 1
  elseif flyType == 2 then
    fly.image = fly2
    fly.speed = 480
    fly.points = 3
  else
    fly.image = fly3
    fly.speed = 580
    fly.points = 5
  end
  fly.x = 850
  table.insert(flies,fly)
end

function love.keypressed(key) -----------------------------------
  -- Space Catch
  if key == "space" and gameState == "playing" then
    frogEating = true
    eatTimer = 0.2
  end
  -- Main Menu Play
  if key == "space" and gameState == "menu" then
    gameState = "playing"
    return
  end
  -- Restart
  if key == "r" and gameState == "gameover" then
    gameState = "playing"
    gameTimer = 30
    score = 0
    flies = {}
    flyTimer = 0
    frogEating = false
    eatTimer = 0
  end
end
