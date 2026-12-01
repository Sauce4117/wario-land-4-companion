-- Clean-room runtime ROM icon decoder for Wario Land 4 (US AWAE / JP AWAJ)
-- Decodes 4bpp tiles & BGR555 palettes directly from the player's loaded ROM
-- via GBA Duo's gfx.decode API. Zero art is bundled in the pack.
-- All addresses verified against lilDavid/warioland4 (asset_database.yaml,
-- src/hud.c, src/game_screen.c, asm/disasm_hud.s, asm/disasm_score.s,
-- asm/blob_0x40F1C8-0x6D3394.s).

local M = {}

local COMMON_PAL_BANK6   = 0x08400AA8 -- sCommonSpritesPal bank 6 (+0x40): CD icon
local COMMON_PAL_BANK7   = 0x08400AC8 -- sCommonSpritesPal bank 7 (+0x60): Hearts & Heart Gauge

-- Per-passage Jewel Piece palettes (OBJ bank 4 override in disasm_score.s)
local PASSAGE_PALS = {
  [0] = 0x08414A64, -- sStageEntryPassagePal
  [1] = 0x08414A84, -- sStageEmeraldPassagePal
  [2] = 0x08414AA4, -- sStageRubyPassagePal
  [3] = 0x08414AC4, -- sStageTopazPassagePal
  [4] = 0x08414AE4, -- sStageSapphirePassagePal
  [5] = 0x08414B04, -- sStageGoldenPyramidPal
}

-- 8x8 HUD icon tile addresses (asset_database.yaml)
local JEWEL_PARTIAL = {
  ne = 0x08404548, -- sJewelPieceIconPartialNEGfx
  se = 0x08404568, -- sJewelPieceIconPartialSEGfx
  sw = 0x08404588, -- sJewelPieceIconPartialSWGfx
  nw = 0x084045A8, -- sJewelPieceIconPartialNWGfx
}

local JEWEL_FULL = {
  ne = 0x084045C8, -- sJewelPieceIconNEGfx
  se = 0x084045E8, -- sJewelPieceIconSEGfx
  sw = 0x08404608, -- sJewelPieceIconSWGfx
  nw = 0x08404628, -- sJewelPieceIconNWGfx
}

local CD_ICON_GFX       = 0x08404648 -- sCDIconGfx (8x8)
local HEART_EMPTY_GFX   = 0x08405288 -- heart_meter_heart_empty.4bpp (8x8)
local HEART_FILLED_GFX  = 0x08405388 -- heart_meter_heart_filled.4bpp (8x8)
local HEART_GAUGE_BASE  = 0x08405C88 -- heart_gauge_empty..full (9 states, 0x100 bytes each, 64x8)

local initialized = false
local supported = false
local staticArt = nil
local passageJewels = {}

local function detectSupportedRom()
  if not mem or not mem.read or not gfx or not gfx.decode then
    return false
  end
  local ok, code = pcall(mem.read, 0x080000AC, 4)
  return ok and (code == "AWAE" or code == "AWAJ")
end

local function buildStaticArt()
  local cd = gfx.decode({
    tiles = CD_ICON_GFX,
    palette = COMMON_PAL_BANK6,
    width = 8,
    height = 8,
  })

  local heartFull = gfx.decode({
    tiles = HEART_FILLED_GFX,
    palette = COMMON_PAL_BANK7,
    width = 8,
    height = 8,
  })

  local heartEmpty = gfx.decode({
    tiles = HEART_EMPTY_GFX,
    palette = COMMON_PAL_BANK7,
    width = 8,
    height = 8,
  })

  local heartGauge = {}
  for n = 0, 8 do
    heartGauge[n] = gfx.decode({
      tiles = HEART_GAUGE_BASE + n * 0x100,
      palette = COMMON_PAL_BANK7,
      width = 64,
      height = 8,
    })
  end

  return {
    cd = cd,
    heartFull = heartFull,
    heartEmpty = heartEmpty,
    heartGauge = heartGauge,
  }
end

function M.init()
  if initialized then return supported end
  initialized = true
  if not detectSupportedRom() then
    supported = false
    staticArt = nil
    return false
  end
  local ok, built = pcall(buildStaticArt)
  if ok and built then
    supported = true
    staticArt = built
  else
    supported = false
    staticArt = nil
  end
  return supported
end

function M.getStatic()
  if not initialized then M.init() end
  if not supported or not staticArt then
    return nil
  end
  return staticArt
end

function M.getJewelIcons(passageId)
  if not initialized then M.init() end
  if not supported then return nil end

  local pal = PASSAGE_PALS[passageId] or PASSAGE_PALS[0]
  local cacheKey = PASSAGE_PALS[passageId] and passageId or 0
  if passageJewels[cacheKey] ~= nil then
    return passageJewels[cacheKey] or nil
  end

  local ok, set = pcall(function()
    return {
      full = {
        ne = gfx.decode({ tiles = JEWEL_FULL.ne, palette = pal, width = 8, height = 8 }),
        se = gfx.decode({ tiles = JEWEL_FULL.se, palette = pal, width = 8, height = 8 }),
        sw = gfx.decode({ tiles = JEWEL_FULL.sw, palette = pal, width = 8, height = 8 }),
        nw = gfx.decode({ tiles = JEWEL_FULL.nw, palette = pal, width = 8, height = 8 }),
      },
      partial = {
        ne = gfx.decode({ tiles = JEWEL_PARTIAL.ne, palette = pal, width = 8, height = 8 }),
        se = gfx.decode({ tiles = JEWEL_PARTIAL.se, palette = pal, width = 8, height = 8 }),
        sw = gfx.decode({ tiles = JEWEL_PARTIAL.sw, palette = pal, width = 8, height = 8 }),
        nw = gfx.decode({ tiles = JEWEL_PARTIAL.nw, palette = pal, width = 8, height = 8 }),
      },
    }
  end)

  if ok and set then
    passageJewels[cacheKey] = set
    return set
  end
  passageJewels[cacheKey] = false
  return nil
end

return M
