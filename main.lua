frogEating = false
eatTimer = 0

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
  love.graphics.draw(background,0,0,0,0.5,0.5)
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
end

function love.update(dt) --------------------------------------
  if frogEating then
    eatTimer = eatTimer - dt
    if eatTimer <= 0 then
      frogEating = false
    end
  end
end

function love.keypressed(key) -----------------------------------
  if key == "space" then
    frogEating = true
    eatTimer = 5
  end
end
