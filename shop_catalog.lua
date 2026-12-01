-- Wario Land 4 Clean-Room Boss Helper Shop & Game Corner Catalog
-- Verified against _decomp/warioland4/include/main.h (enum ShopItem),
-- asm/disasm_shop.s (sUnk_872FF64 u16[3][9] difficulty price table),
-- and asm/minigames/disasm_{homerun_derby,wario_hop,roulette}.s.

local DIFFICULTY_NAMES = {
  [0] = "NORMAL",
  [1] = "HARD",
  [2] = "S-HARD",
}

local ITEM_NAMES = {
  [0] = "NONE",
  [1] = "Apple Bomb",
  [2] = "Blast Cannon",
  [3] = "Vizorman",
  [4] = "Bugle",
  [5] = "Black Dog",
  [6] = "Large Lips",
  [7] = "Big Fist",
  [8] = "Black Dragon",
}

-- Base costs by difficulty (0=Normal, 1=Hard, 2=S-Hard) matching ROM sUnk_872FF64
local ITEM_COSTS = {
  [1] = { [0] = 2,  [1] = 3,  [2] = 4  }, -- Apple Bomb
  [2] = { [0] = 2,  [1] = 3,  [2] = 4  }, -- Blast Cannon
  [3] = { [0] = 4,  [1] = 6,  [2] = 8  }, -- Vizorman
  [4] = { [0] = 6,  [1] = 9,  [2] = 12 }, -- Bugle
  [5] = { [0] = 10, [1] = 15, [2] = 20 }, -- Black Dog
  [6] = { [0] = 10, [1] = 15, [2] = 20 }, -- Large Lips
  [7] = { [0] = 10, [1] = 15, [2] = 20 }, -- Big Fist
  [8] = { [0] = 10, [1] = 15, [2] = 20 }, -- Black Dragon
}

local BOSS_DATA = {
  [0] = {
    bossName = "Spoiled Rotten",
    available = { 1, 2, 3, 4 },
    damage = { [1] = 2, [2] = 3, [3] = 6, [4] = 8 },
    bestId = 4,
    highThreshold = 6,
  },
  [1] = {
    bossName = "Cractus",
    available = { 1, 2, 3, 4, 5, 6, 7, 8 },
    damage = { [1] = 2, [2] = 3, [3] = 4, [4] = 5, [5] = 7, [6] = 9, [7] = 8, [8] = 10 },
    bestId = 8,
    highThreshold = 7,
  },
  [2] = {
    bossName = "Cuckoo Condor",
    available = { 1, 2, 3, 4, 5, 6, 7, 8 },
    damage = { [1] = 2, [2] = 2, [3] = 3, [4] = 4, [5] = 9, [6] = 8, [7] = 12, [8] = 7 },
    bestId = 7,
    highThreshold = 7,
  },
  [3] = {
    bossName = "Aerodent",
    available = { 1, 2, 3, 4, 5, 6, 7, 8 },
    damage = { [1] = 1, [2] = 2, [3] = 3, [4] = 4, [5] = 8, [6] = 14, [7] = 7, [8] = 9 },
    bestId = 6,
    highThreshold = 7,
  },
  [4] = {
    bossName = "Catbat",
    available = { 1, 2, 3, 4, 5, 6, 7, 8 },
    damage = { [1] = 2, [2] = 1, [3] = 3, [4] = 4, [5] = 10, [6] = 7, [7] = 9, [8] = 8 },
    bestId = 5,
    highThreshold = 7,
  },
  [5] = {
    bossName = "Golden Diva",
    available = { 1, 2, 3, 4, 5, 6, 7, 8 },
    damage = { [1] = 1, [2] = 1, [3] = 2, [4] = 3, [5] = 8, [6] = 5, [7] = 6, [8] = 7 },
    bestId = 5,
    highThreshold = 5,
  },
}

-- Prebuild clean [passageId][difficulty] lookup table for O(1) runtime access
local BY_PASSAGE_DIFF = {}
for pId = 0, 5 do
  local b = BOSS_DATA[pId]
  BY_PASSAGE_DIFF[pId] = {}
  for diff = 0, 2 do
    local items = {}
    for idx, itemId in ipairs(b.available) do
      local dmg = b.damage[itemId] or 1
      local tier = "LOW"
      if itemId == b.bestId then
        tier = "BEST"
      elseif dmg >= b.highThreshold then
        tier = "HIGH"
      end
      items[idx] = {
        id = itemId,
        name = ITEM_NAMES[itemId],
        cost = ITEM_COSTS[itemId][diff],
        damage = dmg,
        tier = tier,
        isBest = (tier == "BEST"),
        isHigh = (tier == "HIGH"),
      }
    end
    BY_PASSAGE_DIFF[pId][diff] = {
      bossName = b.bossName,
      difficultyName = DIFFICULTY_NAMES[diff],
      items = items,
    }
  end
end

-- Homerun Derby pitch type labels decoded from gUnk_3004A10 + 4 (sUnk_871D604 / sUnk_871D627)
local PITCH_NAMES = {
  [0] = "FASTBALL",
  [1] = "SLOWBALL",
  [2] = "CURVEBALL",
  [3] = "ZIG-ZAG",
  [4] = "CHANGEUP",
}

return {
  difficultyNames = DIFFICULTY_NAMES,
  itemNames = ITEM_NAMES,
  pitchNames = PITCH_NAMES,
  byPassageDiff = BY_PASSAGE_DIFF,
  getShop = function(passageId, difficulty)
    local p = BY_PASSAGE_DIFF[passageId] or BY_PASSAGE_DIFF[1]
    return p[difficulty] or p[0]
  end,
}
