#!/usr/bin/env bash
set -euo pipefail

echo ">>> Checking Homebrew..."
if ! command -v brew >/dev/null 2>&1; then
  echo "Homebrew not found. Install from https://brew.sh and re-run."
  exit 1
fi

echo ">>> Installing LÖVE via Homebrew cask..."
brew install --cask love

echo ">>> Verifying install..."
love --version

echo ">>> Scaffolding a tiny starter game in LoveGame/ ..."
mkdir -p LoveGame && cd LoveGame

# main.lua: minimal loop you can extend immediately
cat > main.lua <<'LUA'
function love.load()
  love.window.setTitle("LÖVE Starter")
  player = { x = 200, y = 200, r = 20, speed = 200 }
end

function love.update(dt)
  if love.keyboard.isDown('left','a')  then player.x = player.x - player.speed*dt end
  if love.keyboard.isDown('right','d') then player.x = player.x + player.speed*dt end
  if love.keyboard.isDown('up','w')    then player.y = player.y - player.speed*dt end
  if love.keyboard.isDown('down','s')  then player.y = player.y + player.speed*dt end
end

function love.draw()
  love.graphics.circle('line', player.x, player.y, player.r)
  love.graphics.print("Hello, LÖVE. Edit main.lua and hit Cmd+R.", 10, 10)
end
LUA

# make a quick pack command to build a .love file
cat > pack.sh <<'SH'
#!/usr/bin/env bash
set -euo pipefail
NAME=${1:-game}
rm -f "$NAME.love"
zip -9 -qr "$NAME.love" . -x "*.git*" -x "pack.sh"
echo "Built $NAME.love"
SH
chmod +x pack.sh

echo ">>> First run!"
love .

echo ">>> Done. Next steps:"
echo "  - Edit main.lua in vim, re-run with: love ."
echo "  - Package as .love: ./pack.sh mygame"

