-- Wario Land 4 Clean-Room Companion (GBA Duo Lua 5.4)
-- All IWRAM addresses and ROM table structures verified against lilDavid/warioland4:
--   linker.ld, include/global_data.h, include/main.h, include/score.h,
--   include/wario.h, include/sprite.h, asm/disasm_0x06AF4C.s, asm/disasm_block.s,
--   asm/disasm_score.s, asm/sprite_ai/disasm_switch.s

local ADDR = {
  PASSAGE_ID       = 0x03000002, -- u8  gCurrentPassage (0=Entry .. 5=Golden)
  STAGE_NUMBER     = 0x03000003, -- u8  gCurrentStageNumber (0..3 normal, 4=Boss, 5=Minigames)
  STAGE_ID         = 0x03000004, -- s8  gCurrentStageID (index into level header table)
  FROG_COINS          = 0x03000008, -- u16 gMedalCount (Frog Coins / Medals, 0..999)
  MINIGAME_BEST_HR    = 0x0300000A, -- u16 gMinigameHighScores[0] (Wario's Homerun Derby)
  MINIGAME_BEST_HOP   = 0x0300000C, -- u16 gMinigameHighScores[1] (The Wario Hop)
  MINIGAME_BEST_ROUL  = 0x0300000E, -- u16 gMinigameHighScores[2] (Wario's Roulette)
  DIFFICULTY          = 0x03000017, -- u8  gDifficulty (0=Normal, 1=Hard, 2=S-Hard)
  LEVEL_DATA_ID    = 0x03000023, -- u8  gUnk_3000023 (room/door ROM pointer table index)
  CURRENT_ROOM     = 0x03000024, -- u8  gCurrentRoom (active room ID within current stage)
  SWITCH_ESCAPE    = 0x03000032, -- u8  gSwitchStates[SWITCH_ESCAPE] (0x0300002E + 4)
  TIMER_STATE      = 0x03000047, -- u8  gTimerState (0=off, 1=counting, 2=time up, 4=death)
  BG1_WIDTH_TILES  = 0x03000060, -- u16 gBackgroundInfo.bg1Width (room width in 16x16 tiles)
  BG1_HEIGHT_TILES = 0x03000062, -- u16 gBackgroundInfo.bg1Height (room height in 16x16 tiles)
  CAM_X_SCROLL       = 0x030000AC, -- u16 gBackgroundScroll.bg1Horizontal
  CAM_Y_SCROLL       = 0x030000AE, -- u16 gBackgroundScroll.bg1Vertical
  COLLECTION_TABLE   = 0x03000A68, -- struct ItemCollection gCurrentCollection[7][6] (passage*24 + stage*4)
  HIGH_SCORE_TABLE   = 0x03000B10, -- s32 gHighScoreTable[7][4] (passage*16 + stage*4, 10-pt units)
  ESCAPE_SEC_ONES    = 0x03000BF0, -- u8  gUnk_3000BF0[0] (escape timer seconds ones digit 0..9)
  ESCAPE_SEC_TENS  = 0x03000BF1, -- u8  gUnk_3000BF0[1] (escape timer seconds tens digit 0..5)
  ESCAPE_MINUTES   = 0x03000BF2, -- u8  gUnk_3000BF0[2] (escape timer minutes digit 0..9)
  TOTAL_SCORE      = 0x03000BF4, -- s32 gTotalScore (stored in 10-point units; SCORE_RATIO = 10)
  STAGE_SCORE      = 0x03000BF8, -- s32 gStageScore (stored in 10-point units; SCORE_RATIO = 10)
  ENEMIES_KILLED   = 0x03000C06, -- u8  gUnk_3000C06
  JEWEL_NE         = 0x03000C07, -- u8  gCollectedNEJewelPiece
  JEWEL_SE         = 0x03000C08, -- u8  gCollectedSEJewelPiece
  JEWEL_SW         = 0x03000C09, -- u8  gCollectedSWJewelPiece
  JEWEL_NW         = 0x03000C0A, -- u8  gCollectedNWJewelPiece
  COLLECTED_CD     = 0x03000C0B, -- u8  gCollectedCD
  COLLECTED_KEYZER = 0x03000C0C, -- u8  gCollectedKeyzer
  SWITCH_PRESSED   = 0x03000C0D, -- u8  gSwitchPressed (Frog Switch activated flag)
  CURRENT_SHOP_ITEM   = 0x03000C38, -- u8  gCurrentShopItem (0=None, 1..8=ShopItem)
  SCENE_MODE          = 0x03000C3A, -- s16 gMainGameMode (2=Game, 4=Pause, 6=Minigames, 7=Item Shop)
  SUB_GAME_MODE       = 0x03000C3C, -- s16 gSubGameMode (Minigame dispatcher: 0..4 Lobby, 5..8 Derby, 9..12 Hop, 13..16 Roulette)
  WARIO_EFFECT        = 0x03001898, -- u8  gWarioData.reaction (enum WarioReaction 0..11)
  WARIO_ANIM          = 0x03001899, -- u8  gWarioData.pose
  WARIO_INVULN        = 0x0300189C, -- u8  gWarioData.damageTimer
  WARIO_X             = 0x030018AA, -- u16 gWarioData.xPosition (1/4-px units; 16px tile = 64)
  WARIO_Y             = 0x030018AC, -- u16 gWarioData.yPosition (1/4-px units; 16px tile = 64)
  HEART_METER         = 0x03001910, -- u8  gHeartMeter.current (0..8)
  HEART_GAUGE         = 0x03001914, -- u8  gHeartGauge.current (0..8)
  MINIGAME_LOBBY_SEL  = 0x030047B8, -- u8  gUnk_30047B8 (0=Derby, 1=Hop, 2=Roulette, 3=Exit)
  MINIGAME_PHASE      = 0x030047B9, -- u8  gUnk_30047B9 (Per-minigame state machine)
  MINIGAME_SCORE      = 0x030047D6, -- u16 gUnk_30047D6 (Live minigame score, 0..999)
  ROULETTE_ACTIVE_RL  = 0x03004866, -- u8  gUnk_3004866 (Active reel index 0..2)
  ROULETTE_LOCK_1     = 0x03004894, -- u8  gUnk_3004890 + 4 (Reel 1 Hat/Eyes locked part)
  ROULETTE_LOCK_2     = 0x0300489C, -- u8  gUnk_3004898 + 4 (Reel 2 Nose/Stache locked part)
  ROULETTE_LOCK_3     = 0x030048A4, -- u8  gUnk_30048A0 + 4 (Reel 3 Mouth/Chin locked part)
  ROULETTE_TARGET_1   = 0x0300490A, -- u8  gUnk_300490A[0] (Target Hat/Eyes part)
  ROULETTE_TARGET_2   = 0x0300490B, -- u8  gUnk_300490A[1] (Target Nose/Stache part)
  ROULETTE_TARGET_3   = 0x0300490C, -- u8  gUnk_300490A[2] (Target Mouth/Chin part)
  DERBY_ROUND         = 0x030049FC, -- u8  gUnk_30049FC (Homerun Derby pitcher round index)
  DERBY_PITCH_TYPE    = 0x03004A14, -- u8  gUnk_3004A10 + 4 (Active pitch type ID)
  DERBY_PITCH_NUM     = 0x03004A15, -- u8  gUnk_3004A10 + 5 (Pitch # within 5-pitch set)
  DERBY_OUTS          = 0x03004A2C, -- u8  gUnk_3004A2C (Outs/misses 0..3)
  SHOP_CURSOR         = 0x03004A48, -- u8  gUnk_3004A40 + 8 (Live Item Shop cursor index 0..8)
}

-- Verified US (AWAE) & JP (AWAJ) ROM metadata tables (asm/disasm_0x06AF4C.s, disasm_block.s, disasm_shop.s)
local ROM_TABLES = {
  LEVEL_HEADER = 0x08639068, -- sUnk_8639068 (12 bytes/entry: +0 dataId, +1 roomCount)
  ROOM_HEADERS = 0x0878F280, -- sUnk_878F280 (u32[] -> RoomHeader[44 bytes]: +12 pBg1Data, +28/+32/+36 sprites)
  DOOR_TABLES  = 0x0878F21C, -- sUnk_878F21C (u32[] -> Door[12 bytes]: +0 type, +1 room, +6 destDoor)
  SHOP_PRICES  = 0x0872FF64, -- sUnk_872FF64 (u16[3][9]: difficulty * 18 + itemIdx * 2)
}

-- Viewport dimensions matching .map-stage (inset 2px inside 504x294 .map-frame)
local STAGE_W = 500
local STAGE_H = 290
local STAGE_PAD = 18

-- Verified GM_* constants from include/main.h
local GM_STAGE_SELECT = 1
local GM_GAME_SCREEN  = 2
local GM_PAUSE        = 4
local GM_MINIGAMES    = 6
local GM_ITEM_SHOP    = 7
local GM_FILE_SELECT  = 9

local PASSAGE_NAMES = {
  [0] = "Entry Passage",
  [1] = "Emerald Passage",
  [2] = "Ruby Passage",
  [3] = "Topaz Passage",
  [4] = "Sapphire Passage",
  [5] = "Golden Pyramid",
  [6] = "Sound Room",
}

-- Verified enum WarioReaction order from include/wario.h
local TRANSFORMATIONS = {
  [0]  = { name = "NORMAL",   hint = "Dash attack (B), shoulder bash, roll down slopes, and ground pound." },
  [1]  = { name = "SWIMMING", hint = "Underwater controls: tap A to swim and B for a quick underwater dash." },
  [2]  = { name = "FLAMING",  hint = "Runs uncontrollably; ignites bonfire blocks once completely engulfed." },
  [3]  = { name = "FAT",      hint = "Heavy smash crushes cracked floors and enemies; walk to burn it off." },
  [4]  = { name = "FROZEN",   hint = "Slides across floors and ice until slamming into a solid wall." },
  [5]  = { name = "ZOMBIE",   hint = "Slips down through thin floors; light beams or water revert Wario." },
  [6]  = { name = "SNOWMAN",  hint = "Rolls into a giant snowball on slopes that breaks snowball blocks." },
  [7]  = { name = "BOUNCY",   hint = "Spring jumps upward; hold A at bounce peak to reach high ceilings." },
  [8]  = { name = "PUFFY",    hint = "Floats steadily upward like a balloon until touching a ceiling." },
  [9]  = { name = "VAMPIRE",  hint = "Tap A to fly as Bat Wario; light beams or water revert Wario." },
  [10] = { name = "FLAT",     hint = "Glides slowly across wide gaps and slips through narrow openings." },
  [11] = { name = "MASKED",   hint = "Special hazard reaction; take cover or move to shake it off." },
}

local okOutlines, OUTLINES = pcall(pack.require, "map_outlines")
if not okOutlines or type(OUTLINES) ~= "table" then
  OUTLINES = { passages = {} }
end

local okRomGfx, ROM_GFX = pcall(pack.require, "rom_gfx")
if not okRomGfx or type(ROM_GFX) ~= "table" then
  ROM_GFX = nil
end

local okCatalog, STAGE_CATALOG = pcall(pack.require, "stage_catalog")
if not okCatalog or type(STAGE_CATALOG) ~= "table" then
  STAGE_CATALOG = { stages = {}, find = function() return nil end }
end

local okShop, SHOP_CATALOG = pcall(pack.require, "shop_catalog")
if not okShop or type(SHOP_CATALOG) ~= "table" then
  SHOP_CATALOG = {
    difficultyNames = { [0] = "NORMAL", [1] = "HARD", [2] = "S-HARD" },
    itemNames = { [0] = "NONE" },
    pitchNames = {},
    getShop = function() return { bossName = "Boss", difficultyName = "NORMAL", items = {} } end,
  }
end

function init()
  if ROM_GFX and ROM_GFX.init then
    pcall(ROM_GFX.init)
  end
end

local romCode = nil
local cachedStageKey = nil
local cachedRomLevel = nil

-- Smooth camera state for auto-panning long or tall stage maps around Wario
local MIN_FOLLOW_SCALE = 0.44
local camOffX = nil
local camOffY = nil
local camStageKey = ""
local camModePrev = ""

-- Visit counter to auto-reset Game Corner / Item Shop modal state between scene visits
local arcadeVisitId = 0
local prevArcadeScene = -1

-- Visit counter to default SHOW CD to off on every level entry
local levelVisitId = 0
local prevInLevel = false
local prevLevelStageKey = ""

local function clamp(v, lo, hi)
  if v < lo then return lo end
  if v > hi then return hi end
  return v
end

local function round1(v)
  return math.floor(v * 10 + 0.5) / 10
end

local function round2(v)
  return math.floor(v * 100 + 0.5) / 100
end

local function isRomPtr(addr)
  return addr >= 0x08000000 and addr < 0x08800000
end

local function detectRomCode()
  if romCode ~= nil then return romCode end
  local ok, raw = pcall(mem.read, 0x080000AC, 4)
  romCode = (ok and type(raw) == "string" and #raw == 4) and raw or ""
  return romCode
end

-- Classify a ROM doorway's wall ("L", "R", "T", "B", or "INT") using exact tile distances
local function classifyDoorWall(dType, x1, x2, y1, y2, wt, ht)
  local distL = x1
  local distR = math.max(0, (wt - 1) - x2)
  local distT = y1
  local distB = math.max(0, (ht - 1) - y2)
  local minH = math.min(distL, distR)
  local minV = math.min(distT, distB)
  local minD = math.min(minH, minV)
  local spanW = math.max(1, x2 - x1 + 1)
  local spanH = math.max(1, y2 - y1 + 1)
  local nx = clamp(((x1 + x2 + 1) * 0.5) / wt, 0.04, 0.96)
  local ny = clamp(((y1 + y2 + 1) * 0.5) / ht, 0.06, 0.94)

  -- Physical boundary seams (dType == 2) always snap to their closest room wall
  if dType == 2 then
    if minH < minV then
      return (distL <= distR) and "L" or "R", nx, ny
    elseif minV < minH then
      return (distT <= distB) and "T" or "B", nx, ny
    else
      -- Tie-breaker: tall doorway favors L/R; wide shaft favors T/B
      if spanH > spanW then
        return (distL <= distR) and "L" or "R", nx, ny
      elseif spanW > spanH then
        return (distT <= distB) and "T" or "B", nx, ny
      elseif math.min(nx, 1 - nx) <= math.min(ny, 1 - ny) then
        return (nx <= 0.5) and "L" or "R", nx, ny
      else
        return (ny <= 0.5) and "T" or "B", nx, ny
      end
    end
  end

  -- Warp doors / pipes (dType 3, 4, 5): snap to L/R if near side edge, else treat as interior
  if distL <= 2 and distL <= distR then
    return "L", nx, ny
  elseif distR <= 2 then
    return "R", nx, ny
  elseif minD <= 2 then
    return (distT <= distB) and "T" or "B", nx, ny
  end
  return "INT", nx, ny
end

-- Zero-overlap 90-degree orthogonal connector router (perimeter ports + fast L/Z + Hanan-grid A*)
local function routeOrthogonalConnectors(placed, rawEdges)
  local CLEAR = 14
  local STUB = 18
  local RAIL = 22
  local OUTER = 34
  local MIN_PORT_SEP = 18
  local BEND_PENALTY = 36
  local CONGEST_PENALTY = 22
  local MAX_ASTAR_POPS = 3000

  local n = #placed
  if n == 0 or #rawEdges == 0 then return {} end

  -- 1. Deduplicate edges by door-pair index and choose perimeter wall for each port
  local seen = {}
  local links = {}
  for _, e in ipairs(rawEdges) do
    local u, v = e.u + 1, e.v + 1
    if u >= 1 and u <= n and v >= 1 and v <= n and u ~= v then
      local key
      if e.srcDoorIdx and e.dstDoorIdx then
        local dLo = math.min(e.srcDoorIdx, e.dstDoorIdx)
        local dHi = math.max(e.srcDoorIdx, e.dstDoorIdx)
        key = dLo .. ":" .. dHi
      else
        key = math.min(u, v) .. ":" .. math.max(u, v) .. ":" .. e.kind
      end
      if not seen[key] then
        seen[key] = true
        local a, b = placed[u], placed[v]
        local function resolveWall(side, roomSelf, nxSelf, nySelf, roomOther, nxOther, nyOther)
          if side == "L" or side == "R" or side == "T" or side == "B" then
            return side
          end
          local sx = roomSelf.x + nxSelf * roomSelf.w
          local sy = roomSelf.y + nySelf * roomSelf.h
          local ox = roomOther.x + nxOther * roomOther.w
          local oy = roomOther.y + nyOther * roomOther.h
          -- Prefer top/bottom when target is above or below; side wall only if strictly beside & overlapping Y
          local overlapY = (roomOther.y < roomSelf.y + roomSelf.h) and (roomOther.y + roomOther.h > roomSelf.y)
          if overlapY and roomOther.x >= roomSelf.x + roomSelf.w then
            return "R"
          elseif overlapY and roomOther.x + roomOther.w <= roomSelf.x then
            return "L"
          elseif oy < sy then
            return "T"
          else
            return "B"
          end
        end

        local wallA = resolveWall(e.srcSide, a, e.srcNx, e.srcNy, b, e.dstNx, e.dstNy)
        local wallB = resolveWall(e.dstSide, b, e.dstNx, e.dstNy, a, e.srcNx, e.srcNy)
        links[#links + 1] = {
          u = u, v = v,
          fromRoom = a.id, toRoom = b.id,
          kind = e.kind,
          isPhysical = e.isPhysical == true,
          wallA = wallA, wallB = wallB,
          rawPosA = (wallA == "L" or wallA == "R") and (a.y + e.srcNy * a.h) or (a.x + e.srcNx * a.w),
          rawPosB = (wallB == "L" or wallB == "R") and (b.y + e.dstNy * b.h) or (b.x + e.dstNx * b.w),
        }
      end
    end
  end

  -- 2. Spread multiple ports sharing the same room wall so pipes never stack on top of each other
  local wallGroups = {}
  local function addPortRef(roomIdx, wall, linkIdx, isEndA, rawCoord)
    local gk = roomIdx .. ":" .. wall
    if not wallGroups[gk] then wallGroups[gk] = {} end
    local g = wallGroups[gk]
    g[#g + 1] = { linkIdx = linkIdx, isEndA = isEndA, coord = rawCoord, roomIdx = roomIdx, wall = wall }
  end
  for i, lnk in ipairs(links) do
    addPortRef(lnk.u, lnk.wallA, i, true, lnk.rawPosA)
    addPortRef(lnk.v, lnk.wallB, i, false, lnk.rawPosB)
  end

  for _, g in pairs(wallGroups) do
    local r = placed[g[1].roomIdx]
    local wall = g[1].wall
    local lo, hi
    if wall == "L" or wall == "R" then
      lo, hi = r.y + 8, r.y + r.h - 8
    else
      lo, hi = r.x + 8, r.x + r.w - 8
    end
    if hi < lo then
      local mid = (lo + hi) * 0.5
      lo, hi = mid, mid
    end
    table.sort(g, function(a, b)
      if a.coord ~= b.coord then return a.coord < b.coord end
      return a.linkIdx < b.linkIdx
    end)
    local count = #g
    local sep = (count > 1) and math.min(MIN_PORT_SEP, (hi - lo) / (count - 1)) or 0
    for idx = 1, count do
      g[idx].coord = clamp(g[idx].coord, lo, hi)
    end
    -- Forward sweep to enforce minimum separation
    for idx = 2, count do
      if g[idx].coord < g[idx - 1].coord + sep then
        g[idx].coord = g[idx - 1].coord + sep
      end
    end
    -- Backward sweep if last port pushed past hi
    if count > 0 and g[count].coord > hi then
      g[count].coord = hi
      for idx = count - 1, 1, -1 do
        if g[idx].coord > g[idx + 1].coord - sep then
          g[idx].coord = math.max(lo, g[idx + 1].coord - sep)
        end
      end
    end
    for _, item in ipairs(g) do
      local lnk = links[item.linkIdx]
      local px, py, nx, ny
      if wall == "L" then
        px, py, nx, ny = r.x, item.coord, -1, 0
      elseif wall == "R" then
        px, py, nx, ny = r.x + r.w, item.coord, 1, 0
      elseif wall == "T" then
        px, py, nx, ny = item.coord, r.y, 0, -1
      else -- "B"
        px, py, nx, ny = item.coord, r.y + r.h, 0, 1
      end
      if item.isEndA then
        lnk.ax, lnk.ay, lnk.anx, lnk.any = px, py, nx, ny
      else
        lnk.bx, lnk.by, lnk.bnx, lnk.bny = px, py, nx, ny
      end
    end
  end

  -- 3. Precompute inflated room obstacles & base Hanan channel coordinates
  local obs = {}
  local minRx, minRy = placed[1].x, placed[1].y
  local maxRx, maxRy = placed[1].x + placed[1].w, placed[1].y + placed[1].h
  local baseXs, baseYs = {}, {}
  for i, r in ipairs(placed) do
    obs[i] = { x1 = r.x - CLEAR, x2 = r.x + r.w + CLEAR, y1 = r.y - CLEAR, y2 = r.y + r.h + CLEAR }
    if r.x < minRx then minRx = r.x end
    if r.y < minRy then minRy = r.y end
    if r.x + r.w > maxRx then maxRx = r.x + r.w end
    if r.y + r.h > maxRy then maxRy = r.y + r.h end
    baseXs[#baseXs + 1] = r.x - RAIL
    baseXs[#baseXs + 1] = r.x + r.w + RAIL
    baseYs[#baseYs + 1] = r.y - RAIL
    baseYs[#baseYs + 1] = r.y + r.h + RAIL
  end
  baseXs[#baseXs + 1] = minRx - OUTER
  baseXs[#baseXs + 1] = maxRx + OUTER
  baseYs[#baseYs + 1] = minRy - OUTER
  baseYs[#baseYs + 1] = maxRy + OUTER

  local function segBlocked(x1, y1, x2, y2, ignoreIdx)
    local loX = (x1 < x2) and x1 or x2
    local hiX = (x1 < x2) and x2 or x1
    local loY = (y1 < y2) and y1 or y2
    local hiY = (y1 < y2) and y2 or y1
    for i = 1, n do
      if i ~= ignoreIdx then
        local o = obs[i]
        if hiX > o.x1 + 0.01 and loX < o.x2 - 0.01 and hiY > o.y1 + 0.01 and loY < o.y2 - 0.01 then
          return true
        end
      end
    end
    return false
  end

  local function polyClear(pts)
    for i = 1, #pts - 1 do
      if segBlocked(pts[i][1], pts[i][2], pts[i + 1][1], pts[i + 1][2]) then
        return false
      end
    end
    return true
  end

  local function simplifyPoints(pts)
    if #pts <= 2 then return pts end
    local out = { pts[1] }
    for i = 2, #pts do
      local prev = out[#out]
      local cur = pts[i]
      if math.abs(cur[1] - prev[1]) > 0.25 or math.abs(cur[2] - prev[2]) > 0.25 then
        if #out >= 2 then
          local pp = out[#out - 1]
          local sameX = math.abs(pp[1] - prev[1]) < 0.25 and math.abs(prev[1] - cur[1]) < 0.25
          local sameY = math.abs(pp[2] - prev[2]) < 0.25 and math.abs(prev[2] - cur[2]) < 0.25
          if sameX or sameY then
            out[#out] = cur
          else
            out[#out + 1] = cur
          end
        else
          out[#out + 1] = cur
        end
      end
    end
    return out
  end

  local function dedupeCoords(arr)
    table.sort(arr)
    local out = {}
    for _, v in ipairs(arr) do
      if #out == 0 or (v - out[#out]) > 0.25 then
        out[#out + 1] = v
      end
    end
    return out
  end

  local function nearestIdx(arr, val)
    local bestI, bestD = 1, math.abs(arr[1] - val)
    for i = 2, #arr do
      local d = math.abs(arr[i] - val)
      if d < bestD then
        bestD = d
        bestI = i
      end
    end
    return bestI
  end

  -- Track routed grid channels so parallel pipes prefer separate lanes
  local usedLane = {}
  local function laneKey(x1, y1, x2, y2)
    local qx1 = math.floor(x1 / 4 + 0.5)
    local qy1 = math.floor(y1 / 4 + 0.5)
    local qx2 = math.floor(x2 / 4 + 0.5)
    local qy2 = math.floor(y2 / 4 + 0.5)
    if qx1 > qx2 or (qx1 == qx2 and qy1 > qy2) then
      qx1, qy1, qx2, qy2 = qx2, qy2, qx1, qy1
    end
    return qx1 .. "," .. qy1 .. ":" .. qx2 .. "," .. qy2
  end

  local function routeAStar(sx, sy, ex, ey, startPrefDir)
    local xs = {}
    for i = 1, #baseXs do xs[i] = baseXs[i] end
    xs[#xs + 1] = sx
    xs[#xs + 1] = ex
    xs = dedupeCoords(xs)

    local ys = {}
    for i = 1, #baseYs do ys[i] = baseYs[i] end
    ys[#ys + 1] = sy
    ys[#ys + 1] = ey
    ys = dedupeCoords(ys)

    local nxCount = #xs
    local nyCount = #ys
    local sIx, sIy = nearestIdx(xs, sx), nearestIdx(ys, sy)
    local eIx, eIy = nearestIdx(xs, ex), nearestIdx(ys, ey)

    -- Compact state key: ((iy - 1) * nxCount + (ix - 1)) * 2 + dir (dir: 1=H, 2=V)
    local function stateId(ix, iy, dir)
      return ((iy - 1) * nxCount + (ix - 1)) * 2 + dir
    end

    -- Binary min-heap keyed on f-score
    local heapF, heapS = {}, {}
    local heapN = 0
    local function heapPush(f, st)
      heapN = heapN + 1
      local i = heapN
      heapF[i] = f
      heapS[i] = st
      while i > 1 do
        local p = i // 2
        if heapF[p] <= heapF[i] then break end
        heapF[p], heapF[i] = heapF[i], heapF[p]
        heapS[p], heapS[i] = heapS[i], heapS[p]
        i = p
      end
    end
    local function heapPop()
      if heapN == 0 then return nil end
      local topS = heapS[1]
      heapF[1] = heapF[heapN]
      heapS[1] = heapS[heapN]
      heapF[heapN] = nil
      heapS[heapN] = nil
      heapN = heapN - 1
      local i = 1
      while true do
        local l = i * 2
        if l > heapN then break end
        local r = l + 1
        local sm = (r <= heapN and heapF[r] < heapF[l]) and r or l
        if heapF[i] <= heapF[sm] then break end
        heapF[i], heapF[sm] = heapF[sm], heapF[i]
        heapS[i], heapS[sm] = heapS[sm], heapS[i]
        i = sm
      end
      return topS
    end

    local gScore = {}
    local cameFrom = {}
    local closed = {}

    local h0 = math.abs(xs[sIx] - xs[eIx]) + math.abs(ys[sIy] - ys[eIy])
    for d = 1, 2 do
      local st = stateId(sIx, sIy, d)
      local initCost = (d == startPrefDir) and 0 or 12
      gScore[st] = initCost
      heapPush(initCost + h0, st)
    end

    local goalState = nil
    local pops = 0
    local dirs = { { -1, 0, 1 }, { 1, 0, 1 }, { 0, -1, 2 }, { 0, 1, 2 } }

    while heapN > 0 and pops < MAX_ASTAR_POPS do
      local cur = heapPop()
      if not closed[cur] then
        closed[cur] = true
        pops = pops + 1
        local dir = ((cur - 1) % 2) + 1
        local cell = (cur - dir) // 2
        local ix = (cell % nxCount) + 1
        local iy = (cell // nxCount) + 1

        if ix == eIx and iy == eIy then
          goalState = cur
          break
        end

        local curX, curY = xs[ix], ys[iy]
        local curG = gScore[cur]
        for k = 1, 4 do
          local ddx, ddy, ndir = dirs[k][1], dirs[k][2], dirs[k][3]
          local nix, niy = ix + ddx, iy + ddy
          if nix >= 1 and nix <= nxCount and niy >= 1 and niy <= nyCount then
            local nst = stateId(nix, niy, ndir)
            if not closed[nst] then
              local nxPos, nyPos = xs[nix], ys[niy]
              if not segBlocked(curX, curY, nxPos, nyPos) then
                local stepDist = math.abs(nxPos - curX) + math.abs(nyPos - curY)
                local bend = (ndir ~= dir) and BEND_PENALTY or 0
                local congest = (usedLane[laneKey(curX, curY, nxPos, nyPos)] or 0) * CONGEST_PENALTY
                local candG = curG + stepDist + bend + congest
                if gScore[nst] == nil or candG < gScore[nst] then
                  gScore[nst] = candG
                  cameFrom[nst] = cur
                  local h = math.abs(nxPos - xs[eIx]) + math.abs(nyPos - ys[eIy])
                  heapPush(candG + h, nst)
                end
              end
            end
          end
        end
      end
    end

    if goalState then
      local rev = {}
      local st = goalState
      while st ~= nil do
        local dir = ((st - 1) % 2) + 1
        local cell = (st - dir) // 2
        local ix = (cell % nxCount) + 1
        local iy = (cell // nxCount) + 1
        rev[#rev + 1] = { xs[ix], ys[iy] }
        st = cameFrom[st]
      end
      local pts = { { sx, sy } }
      if math.abs(sx - xs[sIx]) > 0.01 and math.abs(sy - ys[sIy]) > 0.01 then
        pts[#pts + 1] = { xs[sIx], sy }
      end
      for i = #rev, 1, -1 do
        pts[#pts + 1] = rev[i]
      end
      if math.abs(ex - xs[eIx]) > 0.01 and math.abs(ey - ys[eIy]) > 0.01 then
        pts[#pts + 1] = { xs[eIx], ey }
      end
      pts[#pts + 1] = { ex, ey }
      return pts
    end

    -- Guaranteed unobstructed outer-perimeter bypass fallback
    local topRail = minRy - OUTER
    return { { sx, sy }, { sx, topRail }, { ex, topRail }, { ex, ey } }
  end

  -- Route physical connections first so main corridors get the cleanest direct lanes
  table.sort(links, function(a, b)
    if a.isPhysical ~= b.isPhysical then return a.isPhysical end
    if a.fromRoom ~= b.fromRoom then return a.fromRoom < b.fromRoom end
    return a.toRoom < b.toRoom
  end)

  local connsOut = {}
  for _, lnk in ipairs(links) do
    local ax, ay = lnk.ax, lnk.ay
    local bx, by = lnk.bx, lnk.by
    local stubA = STUB
    local stubB = STUB
    if segBlocked(ax, ay, ax + lnk.anx * stubA, ay + lnk.any * stubA, lnk.u) then
      stubA = math.max(CLEAR + 2, STUB - 4)
    end
    if segBlocked(bx, by, bx + lnk.bnx * stubB, by + lnk.bny * stubB, lnk.v) then
      stubB = math.max(CLEAR + 2, STUB - 4)
    end
    local sx, sy = ax + lnk.anx * stubA, ay + lnk.any * stubA
    local ex, ey = bx + lnk.bnx * stubB, by + lnk.bny * stubB
    local startPrefDir = (lnk.anx ~= 0) and 1 or 2

    -- Fast-path orthogonal candidates (straight -> L-bend -> Z-bend) before A*
    local routed = nil
    if math.abs(sy - ey) < 0.5 and polyClear({ { sx, sy }, { ex, sy } }) then
      routed = { { sx, sy }, { ex, sy } }
    elseif math.abs(sx - ex) < 0.5 and polyClear({ { sx, sy }, { sx, ey } }) then
      routed = { { sx, sy }, { sx, ey } }
    else
      local l1 = { { sx, sy }, { ex, sy }, { ex, ey } }
      local l2 = { { sx, sy }, { sx, ey }, { ex, ey } }
      local midX = (sx + ex) * 0.5
      local midY = (sy + ey) * 0.5
      local z1 = { { sx, sy }, { midX, sy }, { midX, ey }, { ex, ey } }
      local z2 = { { sx, sy }, { sx, midY }, { ex, midY }, { ex, ey } }
      local candidates = (startPrefDir == 1) and { l1, l2, z1, z2 } or { l2, l1, z2, z1 }
      for _, cand in ipairs(candidates) do
        if polyClear(cand) then
          routed = cand
          break
        end
      end
    end

    if not routed then
      routed = routeAStar(sx, sy, ex, ey, startPrefDir)
    end

    -- Assemble full polyline from Port A -> stub -> routed -> stub -> Port B and simplify
    local fullPts = { { ax, ay } }
    for _, pt in ipairs(routed) do
      fullPts[#fullPts + 1] = pt
    end
    fullPts[#fullPts + 1] = { bx, by }
    fullPts = simplifyPoints(fullPts)

    local segs = {}
    for i = 1, #fullPts - 1 do
      local p1, p2 = fullPts[i], fullPts[i + 1]
      -- Snap tiny floating drift to strict orthogonal axis
      local x1, y1, x2, y2 = p1[1], p1[2], p2[1], p2[2]
      if math.abs(x2 - x1) < 0.5 then x2 = x1 end
      if math.abs(y2 - y1) < 0.5 then y2 = y1 end
      if math.abs(x2 - x1) > 0.25 or math.abs(y2 - y1) > 0.25 then
        segs[#segs + 1] = { x1 = x1, y1 = y1, x2 = x2, y2 = y2 }
        local lk = laneKey(x1, y1, x2, y2)
        usedLane[lk] = (usedLane[lk] or 0) + 1
      end
    end

    connsOut[#connsOut + 1] = {
      fromRoom = lnk.fromRoom,
      toRoom = lnk.toRoom,
      kind = lnk.kind,
      segments = segs,
    }
  end

  return connsOut
end

-- Two-phase, strict-hemisphere spatial room layout + zero-overlap 90-degree orthogonal routing
local function layoutRomStage(roomsSpec, edges, levelName, jewelSpots, cdSpots, formRooms)
  local n = #roomsSpec
  if n == 0 then return nil end

  -- Build directed adjacency separating seamless physical seams (dType == 2) from warp doors/pipes
  local adj = {}
  for i = 1, n do adj[i] = {} end
  for _, e in ipairs(edges) do
    local u, v = e.u + 1, e.v + 1
    if u >= 1 and u <= n and v >= 1 and v <= n and u ~= v then
      adj[u][#adj[u] + 1] = {
        to = v, kind = e.kind,
        isPhysical = e.isPhysical == true,
        srcSide = e.srcSide or "INT", dstSide = e.dstSide or "INT",
        srcNx = e.srcNx, srcNy = e.srcNy,
        dstNx = e.dstNx, dstNy = e.dstNy,
      }
      adj[v][#adj[v] + 1] = {
        to = u, kind = e.kind,
        isPhysical = e.isPhysical == true,
        srcSide = e.dstSide or "INT", dstSide = e.srcSide or "INT",
        srcNx = e.dstNx, srcNy = e.dstNy,
        dstNx = e.srcNx, dstNy = e.srcNy,
      }
    end
  end

  -- Sort outgoing edges so physical seams always precede warp doors/pipes
  for i = 1, n do
    table.sort(adj[i], function(a, b)
      if a.isPhysical ~= b.isPhysical then return a.isPhysical end
      return a.to < b.to
    end)
  end

  local start = 1
  for i = 1, n do
    if roomsSpec[i].hasVortex then
      start = i
      break
    end
  end

  local GAP = 62
  local PAD = 48
  local placed = {}
  local placedList = {}

  local function overlapsAny(x, y, w, h)
    for _, p in ipairs(placedList) do
      if x < p.x + p.w + PAD and x + w + PAD > p.x and y < p.y + p.h + PAD and y + h + PAD > p.y then
        return true
      end
    end
    return false
  end

  local function placeRoom(idx, x, y)
    local s = roomsSpec[idx]
    local r = {
      id = s.id,
      label = tostring(s.id),
      x = math.floor(x + 0.5),
      y = math.floor(y + 0.5),
      w = s.w,
      h = s.h,
      rawW = s.rawW,
      rawH = s.rawH,
      hasVortex = s.hasVortex,
      hasFrogSwitch = s.hasFrogSwitch,
    }
    placed[idx] = r
    placedList[#placedList + 1] = r
  end

  -- Strict hemisphere-preserving direction list (never flips a right exit to the left, etc.)
  local function orderedDirections(srcSide, dstSide, srcNy)
    -- Same-side U-turns stack neatly so the pipe loops cleanly outside the shared wall
    if srcSide == "R" and dstSide == "R" then
      return (srcNy >= 0.5) and { "below_align_r", "above_align_r", "right" } or { "above_align_r", "below_align_r", "right" }
    elseif srcSide == "L" and dstSide == "L" then
      return (srcNy >= 0.5) and { "below_align_l", "above_align_l", "left" } or { "above_align_l", "below_align_l", "left" }
    elseif srcSide == "R" then
      return { "right", "below_right", "above_right" }
    elseif srcSide == "L" then
      return { "left", "below_left", "above_left" }
    elseif srcSide == "B" then
      return { "below", "right_below", "left_below" }
    elseif srcSide == "T" then
      return { "above", "right_above", "left_above" }
    -- Interior doors / pipes: honor destination wall if opposite, else tuck directly above or below
    elseif dstSide == "L" then
      return { "right", "below", "above" }
    elseif dstSide == "R" then
      return { "left", "below", "above" }
    elseif dstSide == "T" then
      return { "below", "above", "right", "left" }
    elseif dstSide == "B" then
      return { "above", "below", "right", "left" }
    elseif srcNy < 0.45 then
      return { "above", "below", "right", "left" }
    else
      return { "below", "above", "right", "left" }
    end
  end

  local function candidatePos(a, bSpec, dir, srcNx, srcNy, dstNx, dstNy, ring)
    local step = GAP + ring * 52
    local doorAx = a.x + srcNx * a.w
    local doorAy = a.y + srcNy * a.h
    local alignX = doorAx - dstNx * bSpec.w
    local alignY = doorAy - dstNy * bSpec.h

    if dir == "right" then
      return a.x + a.w + step, alignY, true
    elseif dir == "left" then
      return a.x - bSpec.w - step, alignY, true
    elseif dir == "below" then
      return alignX, a.y + a.h + step, false
    elseif dir == "above" then
      return alignX, a.y - bSpec.h - step, false
    elseif dir == "below_align_r" then
      return a.x + a.w - bSpec.w, a.y + a.h + step, false
    elseif dir == "above_align_r" then
      return a.x + a.w - bSpec.w, a.y - bSpec.h - step, false
    elseif dir == "below_align_l" then
      return a.x, a.y + a.h + step, false
    elseif dir == "above_align_l" then
      return a.x, a.y - bSpec.h - step, false
    elseif dir == "below_right" then
      return a.x + a.w + GAP, a.y + a.h + step, false
    elseif dir == "above_right" then
      return a.x + a.w + GAP, a.y - bSpec.h - step, false
    elseif dir == "below_left" then
      return a.x - bSpec.w - GAP, a.y + a.h + step, false
    elseif dir == "above_left" then
      return a.x - bSpec.w - GAP, a.y - bSpec.h - step, false
    elseif dir == "right_below" then
      return a.x + a.w + step, a.y + a.h + GAP, true
    elseif dir == "left_below" then
      return a.x - bSpec.w - step, a.y + a.h + GAP, true
    elseif dir == "right_above" then
      return a.x + a.w + step, a.y - bSpec.h - GAP, true
    else -- "left_above"
      return a.x - bSpec.w - step, a.y - bSpec.h - GAP, true
    end
  end

  local function findFreeSpot(a, bSpec, edge)
    local dirs = orderedDirections(edge.srcSide, edge.dstSide, edge.srcNy)
    -- Exhaust rings along the primary exit direction BEFORE falling back to secondary slots
    for _, dir in ipairs(dirs) do
      for ring = 0, 6 do
        local cx, cy, nudgeY = candidatePos(a, bSpec, dir, edge.srcNx, edge.srcNy, edge.dstNx, edge.dstNy, ring)
        if not overlapsAny(cx, cy, bSpec.w, bSpec.h) then
          return cx, cy
        end
        if nudgeY then
          for _, dy in ipairs({ -38, 38, -78, 78, -124, 124 }) do
            if not overlapsAny(cx, cy + dy, bSpec.w, bSpec.h) then
              return cx, cy + dy
            end
          end
        else
          for _, dx in ipairs({ -46, 46, -96, 96, -150, 150 }) do
            if not overlapsAny(cx + dx, cy, bSpec.w, bSpec.h) then
              return cx + dx, cy
            end
          end
        end
      end
    end

    -- Guaranteed hemisphere-preserving outer fallback
    local minLeft, maxRight = placedList[1].x, placedList[1].x + placedList[1].w
    local minTop, maxBottom = placedList[1].y, placedList[1].y + placedList[1].h
    for _, p in ipairs(placedList) do
      if p.x < minLeft then minLeft = p.x end
      if p.x + p.w > maxRight then maxRight = p.x + p.w end
      if p.y < minTop then minTop = p.y end
      if p.y + p.h > maxBottom then maxBottom = p.y + p.h end
    end
    local alignX = a.x + edge.srcNx * a.w - edge.dstNx * bSpec.w
    local alignY = a.y + edge.srcNy * a.h - edge.dstNy * bSpec.h
    if edge.srcSide == "L" then
      return minLeft - bSpec.w - GAP, alignY
    elseif edge.srcSide == "T" then
      return alignX, minTop - bSpec.h - GAP
    elseif edge.srcSide == "B" then
      return alignX, maxBottom + GAP
    else
      return maxRight + GAP, alignY
    end
  end

  -- Two-phase BFS: always drain physical boundary seams (dType == 2) before expanding warp doors/pipes
  placeRoom(start, 0, 0)
  local placedOrder = { start }

  local function drainPhysical()
    local progressed = true
    while progressed do
      progressed = false
      local idx = 1
      while idx <= #placedOrder do
        local cur = placedOrder[idx]
        local a = placed[cur]
        for _, edge in ipairs(adj[cur]) do
          if edge.isPhysical and not placed[edge.to] then
            local bx, by = findFreeSpot(a, roomsSpec[edge.to], edge)
            placeRoom(edge.to, bx, by)
            placedOrder[#placedOrder + 1] = edge.to
            progressed = true
          end
        end
        idx = idx + 1
      end
    end
  end

  drainPhysical()
  local expandedWarp = true
  while expandedWarp do
    expandedWarp = false
    for idx = 1, #placedOrder do
      local cur = placedOrder[idx]
      local a = placed[cur]
      for _, edge in ipairs(adj[cur]) do
        if not placed[edge.to] then
          local bx, by = findFreeSpot(a, roomsSpec[edge.to], edge)
          placeRoom(edge.to, bx, by)
          placedOrder[#placedOrder + 1] = edge.to
          drainPhysical()
          expandedWarp = true
          break
        end
      end
      if expandedWarp then break end
    end
  end

  -- Place any disconnected rooms cleanly underneath
  for i = 1, n do
    if not placed[i] then
      local maxBottom = placedList[1].y + placedList[1].h
      for _, p in ipairs(placedList) do
        if p.y + p.h > maxBottom then maxBottom = p.y + p.h end
      end
      placeRoom(i, 0, maxBottom + GAP)
    end
  end

  -- Route zero-overlap 90-degree orthogonal pipes around all placed rooms
  local conns = routeOrthogonalConnectors(placed, edges)

  -- Normalize bounding box across BOTH rooms and routed pipes to (0, 0)
  local minX, minY = placed[1].x, placed[1].y
  local maxX, maxY = placed[1].x + placed[1].w, placed[1].y + placed[1].h
  for i = 2, n do
    local r = placed[i]
    if r.x < minX then minX = r.x end
    if r.y < minY then minY = r.y end
    if r.x + r.w > maxX then maxX = r.x + r.w end
    if r.y + r.h > maxY then maxY = r.y + r.h end
  end
  for _, c in ipairs(conns) do
    for _, s in ipairs(c.segments) do
      if s.x1 < minX then minX = s.x1 end
      if s.x2 < minX then minX = s.x2 end
      if s.y1 < minY then minY = s.y1 end
      if s.y2 < minY then minY = s.y2 end
      if s.x1 > maxX then maxX = s.x1 end
      if s.x2 > maxX then maxX = s.x2 end
      if s.y1 > maxY then maxY = s.y1 end
      if s.y2 > maxY then maxY = s.y2 end
    end
  end

  for i = 1, n do
    placed[i].x = placed[i].x - minX
    placed[i].y = placed[i].y - minY
  end
  for _, c in ipairs(conns) do
    for _, s in ipairs(c.segments) do
      s.x1 = s.x1 - minX
      s.y1 = s.y1 - minY
      s.x2 = s.x2 - minX
      s.y2 = s.y2 - minY
    end
  end

  return {
    name = levelName,
    bounds = { minX = 0, minY = 0, maxX = maxX - minX, maxY = maxY - minY },
    rooms = placed,
    connections = conns,
    jewels = jewelSpots or {},
    cds = cdSpots or {},
    formRooms = formRooms or {},
  }
end

-- Verified PrimarySpriteID + 1 transformation trigger table (include/sprite.h)
local SPRITE_TO_FORMS = {
  [23]  = { "ZOMBIE" },                                           -- PSPRITE_SKELETON_BIRD
  [24]  = { "FLAMING" },                                          -- PSPRITE_KAENTSUBO
  [31]  = { "BUBBLE" },                                           -- PSPRITE_BUBBLE
  [33]  = { "SNOWMAN" },                                          -- PSPRITE_FALLING_SNOW
  [40]  = { "PUFFY" },                                            -- PSPRITE_BOW_BALLOON
  [62]  = { "VAMPIRE" },                                          -- PSPRITE_MINICULA
  [65]  = { "PUFFY" },                                            -- PSPRITE_BEEZLEY
  [73]  = { "BOUNCY" },                                           -- PSPRITE_MENHANMA
  [79]  = { "FAT" },                                              -- PSPRITE_RINGOSUKI
  [80]  = { "FLAT" },                                             -- PSPRITE_PISTON
  [81]  = { "FLAT" },                                             -- PSPRITE_PISTON_2
  [97]  = { "FROZEN" },                                           -- PSPRITE_YETI
  [99]  = { "FLAMING" },                                          -- PSPRITE_MAGMA
  [107] = { "PUFFY", "FAT", "BOUNCY" },                           -- PSPRITE_HOGGUS (Doodle Woods)
  [109] = { "FLAMING" },                                          -- PSPRITE_BUTATABI
  [120] = { "FAT", "FLAMING", "BOUNCY", "FLAT", "FROZEN", "PUFFY" }, -- PSPRITE_DICE (The Big Board)
  [124] = { "FLAT" },                                             -- PSPRITE_PETBOTTOM
  [127] = { "FLAMING" },                                          -- PSPRITE_CHANDELIER
}

-- Reads real geometric room bounds, Frog Switch, Jewel Piece boxes, transformation triggers & doors from US/JP ROM
local function loadStageFromRom(stageId, levelDataId, difficulty, fallbackName)
  local code = detectRomCode()
  if code ~= "AWAE" and code ~= "AWAJ" then return nil end
  if stageId < 0 or stageId > 40 or levelDataId > 40 then return nil end

  local roomCount = mem.u8(ROM_TABLES.LEVEL_HEADER + stageId * 12 + 1)
  if roomCount == 0 or roomCount > 24 then return nil end

  local roomHdrBase = mem.u32(ROM_TABLES.ROOM_HEADERS + levelDataId * 4)
  local doorBase = mem.u32(ROM_TABLES.DOOR_TABLES + levelDataId * 4)
  if not (isRomPtr(roomHdrBase) and isRomPtr(doorBase)) then return nil end

  -- Read room tile dimensions, Frog Switch, Jewel Piece box coords, and transformation triggers (sprite.h)
  local sprOffset = (difficulty == 1) and 28 or ((difficulty == 2) and 36 or 32)
  local JEWEL_SPRITE_PIECE = { [1] = "NE", [2] = "SE", [3] = "SW", [4] = "NW" }
  local roomsSpec = {}
  local roomTilesW = {}
  local roomTilesH = {}
  local jewelSpots = {}
  local cdSpots = {}
  local formRooms = {}

  for rId = 0, roomCount - 1 do
    local rh = roomHdrBase + rId * 44
    local pBg1 = mem.u32(rh + 12)
    local wTiles, hTiles = 24, 14
    if isRomPtr(pBg1) then
      wTiles = math.max(10, mem.u8(pBg1))
      hTiles = math.max(10, mem.u8(pBg1 + 1))
    end
    roomTilesW[rId] = wTiles
    roomTilesH[rId] = hTiles

    local hasFrog = false
    local pSpr = mem.u32(rh + sprOffset)
    if isRomPtr(pSpr) then
      for sIdx = 0, 63 do
        local yTile = mem.u8(pSpr + sIdx * 3)
        if yTile == 0xFF then break end
        local xTile = mem.u8(pSpr + sIdx * 3 + 1)
        local sId = mem.u8(pSpr + sIdx * 3 + 2)
        if sId == 8 then -- PSPRITE_SWITCH + 1
          hasFrog = true
        elseif sId == 5 then -- PSPRITE_BOX_CD + 1
          cdSpots[#cdSpots + 1] = {
            roomId = rId,
            nx = clamp((xTile + 0.5) / wTiles, 0.08, 0.92),
            ny = clamp((yTile + 0.5) / hTiles, 0.14, 0.86),
          }
        elseif JEWEL_SPRITE_PIECE[sId] then
          jewelSpots[#jewelSpots + 1] = {
            roomId = rId,
            piece = JEWEL_SPRITE_PIECE[sId],
            nx = clamp((xTile + 0.5) / wTiles, 0.08, 0.92),
            ny = clamp((yTile + 0.5) / hTiles, 0.14, 0.86),
          }
        elseif SPRITE_TO_FORMS[sId] then
          for _, fKey in ipairs(SPRITE_TO_FORMS[sId]) do
            if not formRooms[fKey] then formRooms[fKey] = {} end
            formRooms[fKey][rId] = true
          end
        end
      end
    end

    roomsSpec[#roomsSpec + 1] = {
      id = rId,
      w = wTiles * 6,
      h = hTiles * 6,
      rawW = wTiles * 16,
      rawH = hTiles * 16,
      hasVortex = false,
      hasFrogSwitch = hasFrog,
    }
  end

  -- Parse 12-byte Door structs until type == 0, classifying exact exit walls
  local doors = {}
  local vortexRooms = {}
  for idx = 0, 95 do
    local dAddr = doorBase + idx * 12
    local dType = mem.u8(dAddr)
    if dType == 0 then break end
    local dRoom = mem.u8(dAddr + 1)
    local x1 = mem.u8(dAddr + 2)
    local x2 = mem.u8(dAddr + 3)
    local y1 = mem.u8(dAddr + 4)
    local y2 = mem.u8(dAddr + 5)
    local dDest = mem.u8(dAddr + 6)
    local wt = roomTilesW[dRoom] or 24
    local ht = roomTilesH[dRoom] or 14
    local side, nx, ny = classifyDoorWall(dType, x1, x2, y1, y2, wt, ht)
    doors[idx] = {
      idx = idx,
      kind = dType,
      room = dRoom,
      dest = dDest,
      side = side,
      nx = nx,
      ny = ny,
    }
    if dType == 1 then vortexRooms[dRoom] = true end
  end

  local anyVortex = next(vortexRooms) ~= nil
  for i = 1, #roomsSpec do
    local rId = roomsSpec[i].id
    roomsSpec[i].hasVortex = vortexRooms[rId] or (not anyVortex and rId == 0)
  end

  local edges = {}
  for _, d in pairs(doors) do
    local target = doors[d.dest]
    if target and target.room ~= d.room then
      local isPhysical = (d.kind == 2 and target.kind == 2)
      local isPipe = (d.kind == 3 or d.kind == 5 or target.kind == 3 or target.kind == 5)
      edges[#edges + 1] = {
        u = d.room,
        v = target.room,
        srcDoorIdx = d.idx,
        dstDoorIdx = target.idx,
        srcSide = d.side,
        dstSide = target.side,
        srcNx = d.nx,
        srcNy = d.ny,
        dstNx = target.nx,
        dstNy = target.ny,
        isPhysical = isPhysical,
        kind = isPipe and "pipe" or "door",
      }
    end
  end

  return layoutRomStage(roomsSpec, edges, fallbackName, jewelSpots, cdSpots, formRooms)
end

-- Project normalized stage geometry into the 500x290 dp .map-stage viewport,
-- auto-panning around Wario on long/tall maps and switching to full-bounds fitScale
-- when manually zoomed in so 1-finger dragging pans freely across the entire stage.
local function buildMapProjection(
  levelData, currentRoomId, warioX, warioY, bg1W, bg1H, inLevel, fromRom,
  camMode, stageKey, mapZoom, showJewels, jewelCollected, showCd, cdCollected
)
  if not inLevel or not levelData or not levelData.rooms or #levelData.rooms == 0 then
    camOffX = nil
    camOffY = nil
    camStageKey = ""
    camModePrev = ""
    return {
      active = false,
      inactive = true,
      onMap = false,
      showFollowBtn = false,
      showFitBtn = false,
      showCdBtn = false,
      hideCdBtn = false,
      showCdLayer = false,
      showJewelsBtn = false,
      hideJewelsBtn = false,
      showJewelLayer = false,
      rooms = {},
      connectors = {},
      jewels = {},
      cds = {},
      invScale = "scale(1.000)",
      playerX = 0,
      playerY = 0,
    }
  end

  local b = levelData.bounds or { minX = 0, minY = 0, maxX = 1440, maxY = 480 }
  local minX = b.minX or 0
  local minY = b.minY or 0
  local maxX = b.maxX or 1440
  local maxY = b.maxY or 480
  local spanX = math.max(1, maxX - minX)
  local spanY = math.max(1, maxY - minY)
  local usableW = STAGE_W - STAGE_PAD * 2
  local usableH = STAGE_H - STAGE_PAD * 2
  local fitScale = math.min(usableW / spanX, usableH / spanY)

  -- Find Wario's active room and index rooms by id for jewel lookup
  local activeRoom = nil
  local roomById = {}
  for _, r in ipairs(levelData.rooms) do
    roomById[r.id] = r
    if r.id == currentRoomId then
      activeRoom = r
    end
  end

  local warioWorldX = (minX + maxX) * 0.5
  local warioWorldY = (minY + maxY) * 0.5
  local onMap = false
  if activeRoom then
    local roomUnitsW = (bg1W > 0) and (bg1W * 64) or math.max(64, (activeRoom.rawW or activeRoom.w) * 4)
    local roomUnitsH = (bg1H > 0) and (bg1H * 64) or math.max(64, (activeRoom.rawH or activeRoom.h) * 4)
    local nx = clamp(warioX / roomUnitsW, 0.04, 0.96)
    local ny = clamp(warioY / roomUnitsH, 0.08, 0.92)
    warioWorldX = activeRoom.x + nx * activeRoom.w
    warioWorldY = activeRoom.y + ny * activeRoom.h
    onMap = true
  end

  local isScrollable = (fitScale < MIN_FOLLOW_SCALE - 0.005)
  local isZoomedIn = (mapZoom or 1) > 1.02
  local isFitMode = (camMode == "fit")
  local effMode = isZoomedIn and "zoom" or camMode
  local scale
  local targetOffX, targetOffY

  -- When zoomed in (>1x), render full stage bounds so 1-finger drag reaches every room cleanly
  if (not isScrollable) or isFitMode or isZoomedIn then
    scale = fitScale
    targetOffX = (STAGE_W - spanX * scale) * 0.5 - minX * scale
    targetOffY = (STAGE_H - spanY * scale) * 0.5 - minY * scale
  else
    scale = MIN_FOLLOW_SCALE
    local scaledW = spanX * scale
    local scaledH = spanY * scale
    if scaledW <= usableW then
      targetOffX = (STAGE_W - scaledW) * 0.5 - minX * scale
    else
      local minOffX = STAGE_W - STAGE_PAD - maxX * scale
      local maxOffX = STAGE_PAD - minX * scale
      targetOffX = clamp(STAGE_W * 0.5 - warioWorldX * scale, minOffX, maxOffX)
    end
    if scaledH <= usableH then
      targetOffY = (STAGE_H - scaledH) * 0.5 - minY * scale
    else
      local minOffY = STAGE_H - STAGE_PAD - maxY * scale
      local maxOffY = STAGE_PAD - minY * scale
      targetOffY = clamp(STAGE_H * 0.5 - warioWorldY * scale, minOffY, maxOffY)
    end
  end

  -- Snap on stage or camera-mode change; smoothly glide as Wario traverses rooms
  if camOffX == nil or camStageKey ~= stageKey or camModePrev ~= effMode then
    camOffX = targetOffX
    camOffY = targetOffY
  else
    local dx = targetOffX - camOffX
    local dy = targetOffY - camOffY
    camOffX = (math.abs(dx) < 0.8) and targetOffX or (camOffX + dx * 0.35)
    camOffY = (math.abs(dy) < 0.8) and targetOffY or (camOffY + dy * 0.35)
  end
  camStageKey = stageKey
  camModePrev = effMode

  local offX = camOffX
  local offY = camOffY

  -- Inverse-zoom counter-scaling keeps labels, borders, pipes, and pins razor-sharp at 1x-4x zoom
  local effZoom = clamp(mapZoom or 1.0, 1.0, 4.0)
  local invZoom = 1.0 / effZoom
  local invScaleStr = string.format("scale(%.3f)", invZoom)
  local borderPx = round2(math.max(0.5, 2.0 * invZoom))
  local radiusPx = round2(math.max(0.75, 3.0 * invZoom))

  local roomsOut = {}
  for i, r in ipairs(levelData.rooms) do
    local isActive = (r.id == currentRoomId)
    local tag = ""
    if r.hasVortex and r.hasFrogSwitch then
      tag = "V/F"
    elseif r.hasVortex then
      tag = "V"
    elseif r.hasFrogSwitch then
      tag = "F"
    end
    local rx = round1(r.x * scale + offX)
    local ry = round1(r.y * scale + offY)
    roomsOut[i] = {
      id = r.id,
      label = tostring(r.id),
      tag = tag,
      x = rx,
      y = ry,
      w = math.max(18, round1(r.w * scale)),
      h = math.max(16, round1(r.h * scale)),
      labelX = round2(rx + 4.0 * invZoom),
      labelY = round2(ry + 3.0 * invZoom),
      borderPx = borderPx,
      radiusPx = radiusPx,
      invScale = invScaleStr,
      active = isActive,
      hasVortex = r.hasVortex == true,
      hasFrogSwitch = r.hasFrogSwitch == true,
    }
  end

  local connsOut = {}
  local activeConns = {}
  if levelData.connections then
    local function pushSeg(targetList, sx1, sy1, sx2, sy2, isPipe, isActive)
      local baseThick = isActive and 3.5 or (isPipe and 3.0 or 2.5)
      local thick = math.max(0.6, baseThick * invZoom)
      local half = thick * 0.5
      if math.abs(sy1 - sy2) <= math.abs(sx1 - sx2) then
        local lx = math.min(sx1, sx2) - half
        local ty = (sy1 + sy2) * 0.5 - half
        local sw = math.max(thick, math.abs(sx2 - sx1) + thick)
        targetList[#targetList + 1] = {
          x = round2(lx),
          y = round2(ty),
          w = round2(sw),
          h = round2(thick),
          isPipe = isPipe,
          active = isActive,
        }
      else
        local lx = (sx1 + sx2) * 0.5 - half
        local ty = math.min(sy1, sy2) - half
        local sh = math.max(thick, math.abs(sy2 - sy1) + thick)
        targetList[#targetList + 1] = {
          x = round2(lx),
          y = round2(ty),
          w = round2(thick),
          h = round2(sh),
          isPipe = isPipe,
          active = isActive,
        }
      end
    end

    for _, c in ipairs(levelData.connections) do
      local isPipe = (c.kind == "pipe")
      local isActive = (c.fromRoom == currentRoomId or c.toRoom == currentRoomId)
      local bucket = isActive and activeConns or connsOut
      if c.segments and #c.segments > 0 then
        for _, seg in ipairs(c.segments) do
          pushSeg(
            bucket,
            seg.x1 * scale + offX,
            seg.y1 * scale + offY,
            seg.x2 * scale + offX,
            seg.y2 * scale + offY,
            isPipe,
            isActive
          )
        end
      elseif c.fromX and c.toX then
        -- Fallback L-bend if an outline only has endpoint coordinates
        local sx1 = c.fromX * scale + offX
        local sy1 = c.fromY * scale + offY
        local sx2 = c.toX * scale + offX
        local sy2 = c.toY * scale + offY
        local midX = (sx1 + sx2) * 0.5
        if math.abs(sy1 - sy2) < 1.0 then
          pushSeg(bucket, sx1, sy1, sx2, sy2, isPipe, isActive)
        else
          pushSeg(bucket, sx1, sy1, midX, sy1, isPipe, isActive)
          pushSeg(bucket, midX, sy1, midX, sy2, isPipe, isActive)
          pushSeg(bucket, midX, sy2, sx2, sy2, isPipe, isActive)
        end
      end
    end

    -- Append active segments last so bright gold current-room exits paint cleanly on top
    for _, seg in ipairs(activeConns) do
      connsOut[#connsOut + 1] = seg
    end
  end

  -- Project jewel piece box locations onto the map when SHOW JEWELS is enabled
  local jewelsOut = {}
  local hasJewelData = levelData.jewels and #levelData.jewels > 0
  if showJewels and hasJewelData then
    local collectedMap = jewelCollected or {}
    for _, j in ipairs(levelData.jewels) do
      local r = roomById[j.roomId]
      if r then
        local jx = round1((r.x + j.nx * r.w) * scale + offX)
        local jy = round1((r.y + j.ny * r.h) * scale + offY)
        local isDone = collectedMap[j.piece] == true
        jewelsOut[#jewelsOut + 1] = {
          x = jx,
          y = jy,
          piece = j.piece,
          collected = isDone,
          invScale = invScaleStr,
        }
      end
    end
  end

  -- Project CD box locations onto the map when SHOW CD is enabled
  local cdsOut = {}
  local hasCdData = levelData.cds and #levelData.cds > 0
  if showCd and hasCdData then
    local isCdDone = cdCollected == true
    for _, cSpot in ipairs(levelData.cds) do
      local r = roomById[cSpot.roomId]
      if r then
        local cx = round1((r.x + cSpot.nx * r.w) * scale + offX)
        local cy = round1((r.y + cSpot.ny * r.h) * scale + offY)
        cdsOut[#cdsOut + 1] = {
          x = cx,
          y = cy,
          collected = isCdDone,
          invScale = invScaleStr,
        }
      end
    end
  end

  local px = onMap and round1(warioWorldX * scale + offX) or 0
  local py = onMap and round1(warioWorldY * scale + offY) or 0

  local showCamToggle = isScrollable or isZoomedIn
  return {
    active = true,
    inactive = false,
    onMap = onMap,
    showFollowBtn = showCamToggle and (not isFitMode) and (not isZoomedIn),
    showFitBtn = showCamToggle and (isFitMode or isZoomedIn),
    showCdBtn = hasCdData and (not showCd),
    hideCdBtn = hasCdData and showCd,
    showCdLayer = showCd and (#cdsOut > 0),
    showJewelsBtn = hasJewelData and (not showJewels),
    hideJewelsBtn = hasJewelData and showJewels,
    showJewelLayer = showJewels and (#jewelsOut > 0),
    rooms = roomsOut,
    connectors = connsOut,
    jewels = jewelsOut,
    cds = cdsOut,
    invScale = invScaleStr,
    playerX = px,
    playerY = py,
  }
end

local function sceneStandbyMessage(sceneMode)
  if sceneMode == GM_STAGE_SELECT then
    return "PYRAMID HUB", "Select a passage and jump into a level to view the live room map."
  elseif sceneMode == GM_ITEM_SHOP then
    return "ITEM SHOP", "Map paused while visiting the Item Shop."
  elseif sceneMode == GM_MINIGAMES then
    return "MINIGAME CORNER", "Map paused during minigames."
  elseif sceneMode == GM_FILE_SELECT then
    return "FILE SELECT", "Load a save file and enter a stage to begin tracking."
  end
  return "WARIO LAND 4 COMPANION", string.format("Enter a stage to view the live room map (Mode %d).", sceneMode)
end

local function buildStageForms(activeLevel, stageMeta, activeFormName)
  local formInfo = STAGE_CATALOG.formInfo or {}
  local formOrder = STAGE_CATALOG.formOrder or {}
  local romForms = (activeLevel and activeLevel.formRooms) or {}
  local present = {}

  for fKey, _ in pairs(romForms) do
    present[fKey] = true
  end
  if stageMeta and stageMeta.forms then
    for _, fKey in ipairs(stageMeta.forms) do
      present[fKey] = true
    end
  end

  local list = {}
  for _, fKey in ipairs(formOrder) do
    if present[fKey] and formInfo[fKey] then
      local info = formInfo[fKey]
      local roomsText = ""
      if romForms[fKey] then
        local rIds = {}
        for rId, _ in pairs(romForms[fKey]) do
          rIds[#rIds + 1] = rId
        end
        table.sort(rIds)
        if #rIds > 0 then
          local parts = {}
          local limit = math.min(#rIds, 4)
          for k = 1, limit do
            parts[k] = "R" .. tostring(rIds[k])
          end
          roomsText = table.concat(parts, ", ")
          if #rIds > limit then
            roomsText = roomsText .. " +" .. tostring(#rIds - limit)
          end
        end
      end
      list[#list + 1] = {
        name = info.name,
        trigger = info.trigger,
        hint = info.hint,
        roomsText = roomsText,
        hasRooms = roomsText ~= "",
        active = (info.name == activeFormName),
      }
    end
  end

  return list
end

local function buildArcadeState(sceneMode, passageId, difficulty, medals)
  local inMinigame = (sceneMode == GM_MINIGAMES)
  local inShop = (sceneMode == GM_ITEM_SHOP)
  local diffClamped = clamp(difficulty, 0, 2)
  local passClamped = clamp(passageId, 0, 5)
  local shopSpec = SHOP_CATALOG.getShop(passClamped, diffClamped)
  local equippedId = mem.u8(ADDR.CURRENT_SHOP_ITEM)
  local shopCursor = inShop and mem.u8(ADDR.SHOP_CURSOR) or 255
  local romCodeStr = detectRomCode()
  local canReadRomPrices = (romCodeStr == "AWAE" or romCodeStr == "AWAJ")

  -- Build Item Shop List rows with live affordability & ROM-verified costs
  local shopItems = {}
  for idx, item in ipairs(shopSpec.items or {}) do
    local cost = item.cost
    if canReadRomPrices and item.id >= 1 and item.id <= 8 then
      local romCost = mem.u16(ROM_TABLES.SHOP_PRICES + diffClamped * 18 + item.id * 2)
      if romCost >= 1 and romCost <= 99 then
        cost = romCost
      end
    end
    local canAfford = (medals >= cost)
    local isEquipped = (equippedId == item.id)
    local isCursor = inShop and (shopCursor == item.id or (passClamped == 0 and shopCursor == idx))
    local affordText
    if isEquipped then
      affordText = "OWNED"
    elseif canAfford then
      affordText = string.format("BUY · %d LEFT", medals - cost)
    else
      affordText = string.format("NEED +%d", cost - medals)
    end
    shopItems[#shopItems + 1] = {
      name = item.name,
      effText = string.format("%s · %d DMG", item.tier, item.damage),
      costText = string.format("%d M", cost),
      affordText = affordText,
      isBest = item.isBest == true,
      isHigh = item.isHigh == true,
      canAfford = canAfford,
      isEquipped = isEquipped,
      isCursor = isCursor,
    }
  end

  local titleText = ""
  local bestText = ""
  local inActiveMinigame = false
  local inHomerunDerby = false
  local milestoneProg = 0
  local milestoneMax = 3
  local milestoneLabel = "0 / 3"
  local milestoneCue = ""
  local oneAway = false
  local slots = {}

  -- Homerun Derby portrait (-90deg) dedicated readout fields
  local derbyScoreText = "SCORE 0"
  local derbyBestText = "BEST 0"
  local derbyPitchName = "READY"
  local derbyPitchSub = "TYPE #0"
  local derbyRoundText = "RD 1 · #1/5"
  local derbyOutsText = "0 / 3"
  local derbyOutsSub = "3 LEFT"
  local derbyOutsSafe = true
  local derbyOutsDanger = false

  if inMinigame then
    local subMode = mem.s16(ADDR.SUB_GAME_MODE)
    local score = clamp(mem.u16(ADDR.MINIGAME_SCORE), 0, 999)
    local phase = mem.u8(ADDR.MINIGAME_PHASE)
    local bestHR = clamp(mem.u16(ADDR.MINIGAME_BEST_HR), 0, 999)
    local bestHop = clamp(mem.u16(ADDR.MINIGAME_BEST_HOP), 0, 999)
    local bestRoul = clamp(mem.u16(ADDR.MINIGAME_BEST_ROUL), 0, 999)

    if subMode >= 13 and subMode <= 16 then
      -- Wario's Roulette (medal every 3 matched faces)
      inActiveMinigame = true
      milestoneMax = 3
      milestoneProg = score % 3
      local rem = 3 - milestoneProg
      oneAway = (rem == 1)
      titleText = string.format("WARIO'S ROULETTE · %d", score)
      bestText = string.format("BEST %d", bestRoul)
      milestoneLabel = string.format("%d / 3 FACES", milestoneProg)
      milestoneCue = oneAway and "1 AWAY! +1 M" or string.format("%d MORE -> +1 M", rem)

      local t1 = mem.u8(ADDR.ROULETTE_TARGET_1)
      local t2 = mem.u8(ADDR.ROULETTE_TARGET_2)
      local t3 = mem.u8(ADDR.ROULETTE_TARGET_3)
      local l1 = mem.u8(ADDR.ROULETTE_LOCK_1)
      local l2 = mem.u8(ADDR.ROULETTE_LOCK_2)
      local l3 = mem.u8(ADDR.ROULETTE_LOCK_3)

      local function makeReelSlot(label, spinPhase, lockPhase, targetVal, lockedVal)
        local isSpin = (phase == spinPhase)
        local isLocked = (phase >= lockPhase and phase <= 16)
        local isMatch = isLocked and (lockedVal == targetVal)
        local isMiss = isLocked and (lockedVal ~= targetVal)
        local valText = "WAIT"
        local subText = string.format("TARGET #%d", targetVal + 1)
        if isSpin then
          valText = "SPINNING"
        elseif isMatch then
          valText = "MATCH!"
          subText = string.format("PART #%d OK", lockedVal + 1)
        elseif isMiss then
          valText = "MISS"
          subText = string.format("#%d (NEED #%d)", lockedVal + 1, targetVal + 1)
        end
        return {
          label = label,
          valueText = valText,
          subText = subText,
          isSpin = isSpin,
          isMatch = isMatch,
          isMiss = isMiss,
          isActive = isSpin,
        }
      end

      slots = {
        makeReelSlot("EYES", 7, 8, t1, l1),
        makeReelSlot("NOSE", 9, 10, t2, l2),
        makeReelSlot("MOUTH", 11, 12, t3, l3),
      }
    elseif subMode >= 5 and subMode <= 8 then
      -- Wario's Homerun Derby (medal every 3 home runs, -90deg portrait mode)
      inActiveMinigame = true
      inHomerunDerby = true
      milestoneMax = 3
      milestoneProg = score % 3
      local rem = 3 - milestoneProg
      oneAway = (rem == 1)
      titleText = string.format("HOMERUN DERBY · %d", score)
      bestText = string.format("BEST %d", bestHR)
      milestoneLabel = string.format("%d / 3 HR", milestoneProg)
      milestoneCue = oneAway and "1 HR AWAY! +1 M" or string.format("%d HR -> +1 M", rem)

      local roundNum = mem.u8(ADDR.DERBY_ROUND) + 1
      local pitchNum = clamp(mem.u8(ADDR.DERBY_PITCH_NUM), 1, 5)
      local pitchId = mem.u8(ADDR.DERBY_PITCH_TYPE)
      local outs = clamp(mem.u8(ADDR.DERBY_OUTS), 0, 3)
      local pitchName = (SHOP_CATALOG.pitchNames and SHOP_CATALOG.pitchNames[pitchId])
        or string.format("PITCH #%d", pitchId)

      derbyScoreText = string.format("SCORE %d", score)
      derbyBestText = string.format("BEST %d", bestHR)
      derbyPitchName = pitchName
      derbyPitchSub = string.format("TYPE #%d", pitchId)
      derbyRoundText = string.format("RD %d · #%d/5", roundNum, pitchNum)
      derbyOutsText = string.format("%d / 3", outs)
      derbyOutsSub = (outs >= 3) and "INNING OVER" or string.format("%d LEFT", 3 - outs)
      derbyOutsSafe = (outs == 0)
      derbyOutsDanger = (outs >= 2)

      slots = {
        {
          label = "PITCHER / COUNT",
          valueText = derbyRoundText,
          subText = "5-PITCH SET",
          isSpin = false, isMatch = false, isMiss = false, isActive = false,
        },
        {
          label = "ACTIVE PITCH",
          valueText = derbyPitchName,
          subText = derbyPitchSub,
          isSpin = true, isMatch = false, isMiss = false, isActive = true,
        },
        {
          label = "OUTS / LIMIT",
          valueText = derbyOutsText,
          subText = derbyOutsSub,
          isSpin = false, isMatch = derbyOutsSafe, isMiss = derbyOutsDanger, isActive = false,
        },
      }
    elseif subMode >= 9 and subMode <= 12 then
      -- The Wario Hop (medal every 15 jumps)
      inActiveMinigame = true
      milestoneMax = 15
      milestoneProg = score % 15
      local rem = 15 - milestoneProg
      oneAway = (rem == 1)
      titleText = string.format("THE WARIO HOP · %d", score)
      bestText = string.format("BEST %d", bestHop)
      milestoneLabel = string.format("%d / 15 JUMPS", milestoneProg)
      milestoneCue = oneAway and "1 JUMP AWAY!" or string.format("%d MORE -> +1 M", rem)

      slots = {
        {
          label = "LIVE JUMPS",
          valueText = tostring(score),
          subText = "EVERY 15 = +1 M",
          isSpin = false, isMatch = oneAway, isMiss = false, isActive = true,
        },
        {
          label = "TO NEXT MEDAL",
          valueText = string.format("%d LEFT", rem),
          subText = oneAway and "ALMOST THERE!" or "KEEP HOPPING",
          isSpin = oneAway, isMatch = false, isMiss = false, isActive = oneAway,
        },
        {
          label = "PERSONAL BEST",
          valueText = tostring(bestHop),
          subText = (score > 0 and score >= bestHop) and "NEW RECORD!" or "HIGH SCORE",
          isSpin = false, isMatch = (score > 0 and score >= bestHop), isMiss = false, isActive = false,
        },
      }
    else
      -- Game Corner Lobby (gSubGameMode 0..4): 3 clean cabinet cards only
      local sel = mem.u8(ADDR.MINIGAME_LOBBY_SEL)
      slots = {
        {
          label = "HOMERUN DERBY",
          valueText = string.format("BEST %d", bestHR),
          subText = "+1 MEDAL / 3 HR",
          isSpin = (sel == 0), isMatch = false, isMiss = false, isActive = (sel == 0),
        },
        {
          label = "THE WARIO HOP",
          valueText = string.format("BEST %d", bestHop),
          subText = "+1 MEDAL / 15",
          isSpin = (sel == 1), isMatch = false, isMiss = false, isActive = (sel == 1),
        },
        {
          label = "WARIO ROULETTE",
          valueText = string.format("BEST %d", bestRoul),
          subText = "+1 MEDAL / 3",
          isSpin = (sel == 2), isMatch = false, isMiss = false, isActive = (sel == 2),
        },
      }
    end
  end

  return {
    titleText = titleText,
    bestText = bestText,
    inActiveMinigame = inActiveMinigame,
    inHomerunDerby = inHomerunDerby,
    milestoneProg = milestoneProg,
    milestoneMax = milestoneMax,
    milestoneLabel = milestoneLabel,
    milestoneCue = milestoneCue,
    oneAway = oneAway,
    bossName = shopSpec.bossName,
    diffLabel = shopSpec.difficultyName .. " MODE",
    slots = slots,
    shopItems = shopItems,
    derbyScoreText = derbyScoreText,
    derbyBestText = derbyBestText,
    derbyPitchName = derbyPitchName,
    derbyPitchSub = derbyPitchSub,
    derbyRoundText = derbyRoundText,
    derbyOutsText = derbyOutsText,
    derbyOutsSub = derbyOutsSub,
    derbyOutsSafe = derbyOutsSafe,
    derbyOutsDanger = derbyOutsDanger,
  }
end

local function buildWorldProgress(ui, inLevel, curPassage, curStage, liveBits, liveStagePoints)
  ui = ui or {}
  local filterMode = tostring(ui.worldMode or "all")
  local missingOnly = (filterMode == "missing")
  local openHintKey = tostring(ui.worldHintKey or "")

  local totalJewels, totalCDs, totalCrowns = 0, 0, 0
  local rows = {}

  for _, st in ipairs(STAGE_CATALOG.stages) do
    local p, s = st.passage, st.stage
    local stageKey = p .. ":" .. s
    local bits = mem.u8(ADDR.COLLECTION_TABLE + p * 24 + s * 4)
    local savedScore = math.max(0, mem.s32(ADDR.HIGH_SCORE_TABLE + p * 16 + s * 4)) * 10
    local isHere = inLevel and (p == curPassage) and (s == curStage)

    if isHere then
      bits = bits | liveBits
      if liveStagePoints > savedScore then
        savedScore = liveStagePoints
      end
    end

    local jNE = (bits & 0x01) ~= 0
    local jSE = (bits & 0x02) ~= 0
    local jSW = (bits & 0x04) ~= 0
    local jNW = (bits & 0x08) ~= 0
    local cdFound = st.hasCD and ((bits & 0x10) ~= 0)
    local crownDone = savedScore >= 10000

    local jCount = (jNE and 1 or 0) + (jSE and 1 or 0) + (jSW and 1 or 0) + (jNW and 1 or 0)
    totalJewels = totalJewels + jCount
    if cdFound then totalCDs = totalCDs + 1 end
    if crownDone then totalCrowns = totalCrowns + 1 end

    local stageComplete = (jCount == 4) and (not st.hasCD or cdFound) and crownDone

    if (not missingOnly) or (not stageComplete) then
      local cdMissing = st.hasCD and not cdFound
      local hintOpen = cdMissing and (openHintKey == stageKey)
      rows[#rows + 1] = {
        stageKey = stageKey,
        name = st.name,
        passageName = st.passageName,
        here = isHere,
        p0 = (p == 0), p1 = (p == 1), p2 = (p == 2), p3 = (p == 3), p4 = (p == 4), p5 = (p == 5),
        jNW = jNW, jNE = jNE, jSW = jSW, jSE = jSE,
        noCD = not st.hasCD,
        cdFound = cdFound,
        showHintBtn = cdMissing and not hintOpen,
        showHint = hintOpen,
        cdHintText = "Hint: " .. st.cdHint,
        cdBadge = (not st.hasCD) and "—" or "CD",
        crownDone = crownDone,
        complete = stageComplete,
      }
    end
  end

  return {
    jewelsText = string.format("%d/72", totalJewels),
    cdsText = string.format("%d/16", totalCDs),
    crownsText = string.format("%d/18", totalCrowns),
    modeAll = not missingOnly,
    modeMissing = missingOnly,
    stages = rows,
  }
end

function update(ui)
  local sceneMode     = mem.s16(ADDR.SCENE_MODE)
  local inLevel       = (sceneMode == GM_GAME_SCREEN or sceneMode == GM_PAUSE)

  local passageId     = mem.u8(ADDR.PASSAGE_ID)
  local stageNumber   = mem.u8(ADDR.STAGE_NUMBER)
  local stageId       = mem.s8(ADDR.STAGE_ID)
  local levelDataId   = mem.u8(ADDR.LEVEL_DATA_ID)
  local difficulty    = mem.u8(ADDR.DIFFICULTY)
  local currentRoom   = mem.u8(ADDR.CURRENT_ROOM)
  local bg1W          = mem.u16(ADDR.BG1_WIDTH_TILES)
  local bg1H          = mem.u16(ADDR.BG1_HEIGHT_TILES)

  local warioX        = mem.u16(ADDR.WARIO_X)
  local warioY        = mem.u16(ADDR.WARIO_Y)
  local warioPxX      = warioX >> 2
  local warioPxY      = warioY >> 2

  -- gStageScore & gTotalScore store points divided by SCORE_RATIO (10)
  local stagePoints   = math.max(0, mem.s32(ADDR.STAGE_SCORE)) * 10
  local totalPoints   = math.max(0, mem.s32(ADDR.TOTAL_SCORE)) * 10
  local frogCoins     = clamp(mem.u16(ADDR.FROG_COINS), 0, 999)
  local enemiesKilled = mem.u8(ADDR.ENEMIES_KILLED)
  local effectId      = mem.u8(ADDR.WARIO_EFFECT)
  local warioPose     = mem.u8(ADDR.WARIO_ANIM)

  local hearts        = clamp(mem.u8(ADDR.HEART_METER), 0, 8)
  local heartGauge    = clamp(mem.u8(ADDR.HEART_GAUGE), 0, 8)

  local jNE           = mem.u8(ADDR.JEWEL_NE) ~= 0
  local jSE           = mem.u8(ADDR.JEWEL_SE) ~= 0
  local jSW           = mem.u8(ADDR.JEWEL_SW) ~= 0
  local jNW           = mem.u8(ADDR.JEWEL_NW) ~= 0
  local hasCD         = mem.u8(ADDR.COLLECTED_CD) ~= 0
  local hasKeyzer     = mem.u8(ADDR.COLLECTED_KEYZER) ~= 0

  local switchPressed = mem.u8(ADDR.SWITCH_PRESSED) ~= 0
  local switchState   = mem.u8(ADDR.SWITCH_ESCAPE) ~= 0
  local timerState    = mem.u8(ADDR.TIMER_STATE)
  local secOnes       = clamp(mem.u8(ADDR.ESCAPE_SEC_ONES), 0, 9)
  local secTens       = clamp(mem.u8(ADDR.ESCAPE_SEC_TENS), 0, 5)
  local minutes       = clamp(mem.u8(ADDR.ESCAPE_MINUTES), 0, 9)

  -- Resolve stage metadata from pre-built outlines, upgrading to live ROM geometry on AWAE/AWAJ
  local passageData   = OUTLINES.passages and OUTLINES.passages[passageId]
  local fallbackLevel = passageData and passageData.levels and passageData.levels[stageNumber]
  local passageName   = (passageData and passageData.name) or PASSAGE_NAMES[passageId] or ("Passage " .. tostring(passageId))
  local fallbackName  = (fallbackLevel and fallbackLevel.name) or (inLevel and ("Stage " .. tostring(stageNumber + 1)) or "Pyramid Hub")

  local activeLevel = fallbackLevel
  local fromRom = false
  if inLevel then
    local stageKey = string.format("%d:%d:%d", stageId, levelDataId, difficulty)
    if stageKey ~= cachedStageKey then
      cachedStageKey = stageKey
      local okRom, built = pcall(loadStageFromRom, stageId, levelDataId, difficulty, fallbackName)
      cachedRomLevel = (okRom and built) or false
    end
    if cachedRomLevel then
      activeLevel = cachedRomLevel
      fromRom = true
    end
  end

  local levelName = (activeLevel and activeLevel.name) or fallbackName

  local isBubble = (effectId == 1 and warioPose == 14) -- WPOSE_WATER_BUBBLE_WARIO
  local form
  if isBubble then
    form = {
      name = "BUBBLE",
      hint = "Floats straight upward through strong currents; steer left or right.",
    }
  else
    form = TRANSFORMATIONS[effectId] or {
      name = string.format("FORM 0x%02X", effectId),
      hint = "Active status reaction detected in gWarioData.",
    }
  end

  local escapeActive = inLevel and (switchPressed or switchState or timerState == 1 or timerState == 2)
  local escapeTimerText = ""
  if escapeActive then
    if timerState == 2 or timerState == 4 then
      escapeTimerText = "0:00"
    else
      escapeTimerText = string.format("%d:%d%d", minutes, secTens, secOnes)
    end
  end

  local staticArt = ROM_GFX and ROM_GFX.getStatic and ROM_GFX.getStatic() or nil
  local jewelArt = staticArt and ROM_GFX.getJewelIcons and ROM_GFX.getJewelIcons(passageId) or nil
  local hasArt = (staticArt ~= nil and jewelArt ~= nil)

  local heartPips = {}
  for i = 1, 8 do
    local isFull = i <= hearts
    heartPips[i] = {
      full = isFull,
      icon = hasArt and (isFull and staticArt.heartFull or staticArt.heartEmpty) or "",
    }
  end

  local jewelCount = (jNE and 1 or 0) + (jNW and 1 or 0) + (jSE and 1 or 0) + (jSW and 1 or 0)
  local karaokeDone = stagePoints >= 10000
  local standbyTitle, standbySub = sceneStandbyMessage(sceneMode)

  local currentStageKey = passageId .. ":" .. stageNumber
  local stageMeta = STAGE_CATALOG.find(passageId, stageNumber)
  local stageHasCD = (stageMeta == nil) or (stageMeta.hasCD == true)
  local cdHint = (stageMeta and stageMeta.cdHint) or "Explore hidden passages and bonus rooms."
  local cdMissing = stageHasCD and not hasCD
  local levelHintOpen = cdMissing and (tostring((ui and ui.levelCdHintKey) or "") == currentStageKey)

  local liveBits = (jNE and 0x01 or 0) | (jSE and 0x02 or 0) | (jSW and 0x04 or 0) | (jNW and 0x08 or 0) | (hasCD and 0x10 or 0) | (hasKeyzer and 0x20 or 0)
  local worldProgress = buildWorldProgress(ui, inLevel, passageId, stageNumber, liveBits, stagePoints)

  -- Increment visit key on every new level entry so SHOW CD always defaults off
  if inLevel and ((not prevInLevel) or currentStageKey ~= prevLevelStageKey) then
    levelVisitId = levelVisitId + 1
  end
  prevInLevel = inLevel
  prevLevelStageKey = inLevel and currentStageKey or ""
  local levelVisitKey = tostring(levelVisitId)

  local mapCamMode = tostring((ui and ui.mapCam) or "follow")
  local mapZoomVal = tonumber(ui and ui.mapZoom) or 1.0
  local showJewels = (tostring((ui and ui.showJewels) or "off") == "on")
  local showCd = (tostring((ui and ui.showCdKey) or "") == levelVisitKey)
    and (tostring((ui and ui.showCd) or "off") == "on")
  local savedStageBits = (passageId <= 5 and stageNumber <= 4)
    and mem.u8(ADDR.COLLECTION_TABLE + passageId * 24 + stageNumber * 4) or 0
  local allStageBits = savedStageBits | liveBits
  local jewelCollected = {
    NE = (allStageBits & 0x01) ~= 0,
    SE = (allStageBits & 0x02) ~= 0,
    SW = (allStageBits & 0x04) ~= 0,
    NW = (allStageBits & 0x08) ~= 0,
  }
  local cdCollected = (allStageBits & 0x10) ~= 0
  local mapStageKey = cachedStageKey or currentStageKey
  local mapProj = buildMapProjection(
    activeLevel, currentRoom, warioX, warioY, bg1W, bg1H, inLevel, fromRom,
    mapCamMode, mapStageKey, mapZoomVal, showJewels, jewelCollected, showCd, cdCollected
  )

  local inMinigame = (sceneMode == GM_MINIGAMES)
  local inShop = (sceneMode == GM_ITEM_SHOP)
  local inArcade = inMinigame or inShop
  if inArcade and sceneMode ~= prevArcadeScene then
    arcadeVisitId = arcadeVisitId + 1
  end
  prevArcadeScene = sceneMode
  local arcadeVisitKey = tostring(arcadeVisitId)

  local arcadeState = inArcade and buildArcadeState(sceneMode, passageId, difficulty, frogCoins) or {
    titleText = "",
    bestText = "",
    inActiveMinigame = false,
    inHomerunDerby = false,
    milestoneProg = 0,
    milestoneMax = 3,
    milestoneLabel = "0 / 3",
    milestoneCue = "",
    oneAway = false,
    bossName = "",
    diffLabel = "NORMAL MODE",
    slots = {},
    shopItems = {},
    derbyScoreText = "SCORE 0",
    derbyBestText = "BEST 0",
    derbyPitchName = "READY",
    derbyPitchSub = "TYPE #0",
    derbyRoundText = "RD 1 · #1/5",
    derbyOutsText = "0 / 3",
    derbyOutsSub = "3 LEFT",
    derbyOutsSafe = true,
    derbyOutsDanger = false,
  }

  local modalKeyMatch = (tostring((ui and ui.shopModalKey) or "") == arcadeVisitKey)
  local modalPref = tostring((ui and ui.shopModalState) or "")
  local derbyRotOff = (tostring((ui and ui.derbyRot) or "on") == "off")

  -- Active minigames lock the Game Corner HUD; Item Shop modal is only openable from Lobby or Boss Item Shop
  local showDerbyTate = inMinigame and arcadeState.inHomerunDerby and (not derbyRotOff)
  local showItemShopModal = false
  if inShop then
    showItemShopModal = (not modalKeyMatch) or (modalPref ~= "closed")
  elseif inMinigame and (not arcadeState.inActiveMinigame) then
    showItemShopModal = modalKeyMatch and (modalPref == "open")
  end
  local showGameCorner = inMinigame and (not showItemShopModal) and (not showDerbyTate)
  local showNormalChrome = not showDerbyTate
  local showMainTabs = showNormalChrome and (not showItemShopModal) and (not showGameCorner)
  local showLobbyShopBtn = showGameCorner and (not arcadeState.inActiveMinigame)
  local showTopShopBtn = inShop and showMainTabs
  local showDerbyTateBtn = showGameCorner and arcadeState.inHomerunDerby

  local topPassageName = (inLevel or inShop) and passageName or "WARIO LAND 4"
  local levelName = inLevel and ((activeLevel and activeLevel.name) or fallbackName)
    or (inMinigame and "GAME CORNER" or standbyTitle)
  local showStageFormsView = inLevel and (tostring((ui and ui.showStageForms) or "off") == "on")
  local showLevelMain = inLevel and (not showStageFormsView)
  local stageForms = inLevel and buildStageForms(activeLevel, stageMeta, form.name) or {}

  return {
    inLevel = inLevel,
    standby = not inLevel,
    levelVisitKey = levelVisitKey,
    arcadeVisitKey = arcadeVisitKey,
    showDerbyTate = showDerbyTate,
    showNormalChrome = showNormalChrome,
    showItemShopModal = showItemShopModal,
    showGameCorner = showGameCorner,
    showLobbyShopBtn = showLobbyShopBtn,
    showTopShopBtn = showTopShopBtn,
    showDerbyTateBtn = showDerbyTateBtn,
    showMainTabs = showMainTabs,
    arcade = arcadeState,
    showLevelMain = showLevelMain,
    showStageFormsView = showStageFormsView,
    stageForms = stageForms,
    hasStageForms = (#stageForms > 0),
    noStageForms = (#stageForms == 0),
    standbyTitle = standbyTitle,
    standbySub = standbySub,
    levelStandbySub = "Enter a stage to view live hearts, jewels, CD hints, and active transformation.",
    stageKey = currentStageKey,

    art = {
      hasArt = hasArt,
      noArt = not hasArt,
      heartGaugeIcon = hasArt and (staticArt.heartGauge[heartGauge] or staticArt.heartGauge[0]) or "",
    },

    passageName = topPassageName,
    levelName = levelName,
    levelCoins = stagePoints,
    levelCoinsText = string.format("%05d", math.min(999990, stagePoints)),
    frogCoinsText = string.format("%02d", frogCoins),
    totalScoreText = string.format("%06d", math.min(999990, totalPoints)),
    enemiesKilledText = tostring(enemiesKilled),

    escapeActive = escapeActive,
    escapeTimerText = escapeTimerText,

    roomText = inLevel and tostring(currentRoom) or "--",
    coordText = inLevel and string.format("%d, %d", warioPxX, warioPxY) or "--, --",

    transformName = form.name,
    transformCode = string.format("ID 0x%02X", effectId),
    transformHint = form.hint,
    isTransformed = effectId ~= 0,

    hearts = hearts,
    heartGauge = heartGauge,
    heartsText = string.format("%d / 8", hearts),
    heartGaugeShort = string.format("%d/8", heartGauge),
    heartPips = heartPips,

    loot = {
      jewelNE = jNE,
      jewelNW = jNW,
      jewelSE = jSE,
      jewelSW = jSW,
      jewelNEMissing = not jNE,
      jewelNWMissing = not jNW,
      jewelSEMissing = not jSE,
      jewelSWMissing = not jSW,
      jewelNEIcon = hasArt and (jNE and jewelArt.full.ne or jewelArt.partial.ne) or "",
      jewelNWIcon = hasArt and (jNW and jewelArt.full.nw or jewelArt.partial.nw) or "",
      jewelSEIcon = hasArt and (jSE and jewelArt.full.se or jewelArt.partial.se) or "",
      jewelSWIcon = hasArt and (jSW and jewelArt.full.sw or jewelArt.partial.sw) or "",
      jewelCountText = string.format("%d / 4", jewelCount),
      stageHasCD = stageHasCD,
      stageNoCD = not stageHasCD,
      showCdRomIcon = hasArt and stageHasCD,
      showCdCssIcon = (not hasArt) and stageHasCD,
      hasCD = stageHasCD and hasCD,
      cdIcon = hasArt and staticArt.cd or "",
      cdDim = not hasCD,
      showCdHintBtn = cdMissing and not levelHintOpen,
      showCdHint = levelHintOpen,
      cdHintText = cdHint,
      karaokeDone = karaokeDone,
      karaokeStatus = karaokeDone and "UNLOCKED!" or string.format("%d TO GO", math.max(0, 10000 - stagePoints)),
    },

    world = worldProgress,
    map = mapProj,
  }
end
