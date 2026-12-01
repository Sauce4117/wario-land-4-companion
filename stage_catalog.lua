-- Wario Land 4 Standard Stage, CD & Transformation Catalog (18 standard levels, 16 hidden CDs)
-- Entry Passage (Hall of Hieroglyphs) and Golden Pyramid (Golden Passage) have no CDs.

local FORM_INFO = {
  FLAMING = {
    name = "FLAMING",
    trigger = "Fire hazards / Kaentsubo",
    hint = "Runs uncontrollably; ignites bonfire blocks once completely engulfed.",
  },
  FAT = {
    name = "FAT",
    trigger = "Apples / Ringosuki",
    hint = "Heavy smash crushes cracked floors and enemies; walk to burn it off.",
  },
  FROZEN = {
    name = "FROZEN",
    trigger = "Ice breath / Yeti",
    hint = "Slides across floors and ice until slamming into a solid wall.",
  },
  ZOMBIE = {
    name = "ZOMBIE",
    trigger = "Skeleton Bird",
    hint = "Slips down through thin floors; light beams or water revert Wario.",
  },
  SNOWMAN = {
    name = "SNOWMAN",
    trigger = "Falling snow",
    hint = "Rolls into a giant snowball on slopes that breaks snowball blocks.",
  },
  BOUNCY = {
    name = "BOUNCY",
    trigger = "Hammer / Menhanma",
    hint = "Spring jumps upward; hold A at bounce peak to reach high ceilings.",
  },
  PUFFY = {
    name = "PUFFY",
    trigger = "Beezley / Bow Balloon",
    hint = "Floats steadily upward like a balloon until touching a ceiling.",
  },
  VAMPIRE = {
    name = "VAMPIRE",
    trigger = "Minicula bat",
    hint = "Tap A to fly as Bat Wario; light beams or water revert Wario.",
  },
  FLAT = {
    name = "FLAT",
    trigger = "Crushing piston / weight",
    hint = "Glides slowly across wide gaps and slips through narrow openings.",
  },
  BUBBLE = {
    name = "BUBBLE",
    trigger = "Underwater bubbles",
    hint = "Floats straight upward through strong currents; steer left or right.",
  },
}

local FORM_ORDER = {
  "FAT", "PUFFY", "BUBBLE", "BOUNCY", "FLAT", "FLAMING",
  "SNOWMAN", "FROZEN", "ZOMBIE", "VAMPIRE",
}

local STAGES = {
  -- Entry Passage (No CD)
  {
    passage = 0, stage = 0, passageName = "Entry Passage", name = "Hall of Hieroglyphs",
    hasCD = false, cdTitle = "", cdHint = "No hidden CD in Entry Passage.",
    forms = {},
  },

  -- Emerald Passage (Green CDs)
  {
    passage = 1, stage = 0, passageName = "Emerald Passage", name = "Palm Tree Paradise",
    hasCD = true, cdTitle = "About that Shepherd", cdHint = "Behind a fake wall",
    forms = { "FAT" },
  },
  {
    passage = 1, stage = 1, passageName = "Emerald Passage", name = "Wildflower Fields",
    hasCD = true, cdTitle = "Things That Never Change", cdHint = "Requires a bee sting",
    forms = { "PUFFY", "FAT" },
  },
  {
    passage = 1, stage = 2, passageName = "Emerald Passage", name = "Mystic Lake",
    hasCD = true, cdTitle = "Tomorrow's Blood Pressure", cdHint = "Behind a blue block after the timer",
    forms = { "BUBBLE", "BOUNCY" },
  },
  {
    passage = 1, stage = 3, passageName = "Emerald Passage", name = "Monsoon Jungle",
    hasCD = true, cdTitle = "Beyond the Headrush", cdHint = "Requires Spring Wario",
    forms = { "PUFFY", "BOUNCY", "BUBBLE" },
  },

  -- Ruby Passage (Red CDs)
  {
    passage = 2, stage = 0, passageName = "Ruby Passage", name = "The Curious Factory",
    hasCD = true, cdTitle = "Driftwood & The Island Dog", cdHint = "Near a crushing machine",
    forms = { "FLAT", "FLAMING" },
  },
  {
    passage = 2, stage = 1, passageName = "Ruby Passage", name = "The Toxic Landfill",
    hasCD = true, cdTitle = "The Judge's Feet", cdHint = "Requires Spring Wario / TV blocks",
    forms = { "FAT", "BOUNCY", "FLAT", "PUFFY" },
  },
  {
    passage = 2, stage = 2, passageName = "Ruby Passage", name = "40 Below Fridge",
    hasCD = true, cdTitle = "The Moon's Lamppost", cdHint = "Snowball / basement area",
    forms = { "SNOWMAN", "FROZEN" },
  },
  {
    passage = 2, stage = 3, passageName = "Ruby Passage", name = "Pinball Zone",
    hasCD = true, cdTitle = "Soft Shell", cdHint = "Platform section",
    forms = { "FLAMING", "FAT", "BOUNCY", "FLAT" },
  },

  -- Topaz Passage (Yellow CDs)
  {
    passage = 3, stage = 0, passageName = "Topaz Passage", name = "Toy Block Tower",
    hasCD = true, cdTitle = "So Sleepy", cdHint = "Triangle key route",
    forms = { "FLAMING", "FAT", "BOUNCY" },
  },
  {
    passage = 3, stage = 1, passageName = "Topaz Passage", name = "The Big Board",
    hasCD = true, cdTitle = "The Short Futon", cdHint = "Requires Spring Wario",
    forms = { "FAT", "FLAMING", "BOUNCY", "FLAT", "FROZEN", "PUFFY" },
  },
  {
    passage = 3, stage = 2, passageName = "Topaz Passage", name = "Doodle Woods",
    hasCD = true, cdTitle = "Avocado Song", cdHint = "Pencil area",
    forms = { "PUFFY", "FAT", "BOUNCY" },
  },
  {
    passage = 3, stage = 3, passageName = "Topaz Passage", name = "Domino Row",
    hasCD = true, cdTitle = "Mr. Fly", cdHint = "Domino sequence",
    forms = { "BUBBLE", "FLAMING", "BOUNCY", "FLAT" },
  },

  -- Sapphire Passage (Blue CDs)
  {
    passage = 4, stage = 0, passageName = "Sapphire Passage", name = "Crescent Moon Village",
    hasCD = true, cdTitle = "Yesterday's Words", cdHint = "Requires Bat / Vampire Wario",
    forms = { "ZOMBIE", "VAMPIRE", "SNOWMAN" },
  },
  {
    passage = 4, stage = 1, passageName = "Sapphire Passage", name = "Arabian Night",
    hasCD = true, cdTitle = "The Errand", cdHint = "Magic carpet section",
    forms = { "FLAMING", "ZOMBIE", "FROZEN" },
  },
  {
    passage = 4, stage = 2, passageName = "Sapphire Passage", name = "Fiery Cavern",
    hasCD = true, cdTitle = "You and Your Shoes", cdHint = "Snowball / ice block area",
    forms = { "FLAMING", "FROZEN", "SNOWMAN" },
  },
  {
    passage = 4, stage = 3, passageName = "Sapphire Passage", name = "Hotel Horror",
    hasCD = true, cdTitle = "Mr. Ether & Planaria", cdHint = "Requires Zombie Wario",
    forms = { "ZOMBIE", "VAMPIRE", "FAT" },
  },

  -- Golden Pyramid (No CD)
  {
    passage = 5, stage = 0, passageName = "Golden Pyramid", name = "Golden Passage",
    hasCD = false, cdTitle = "", cdHint = "No hidden CD in Golden Passage.",
    forms = { "FLAMING", "FAT", "BOUNCY", "FLAT", "PUFFY", "ZOMBIE", "VAMPIRE" },
  },
}

local BY_KEY = {}
for _, s in ipairs(STAGES) do
  BY_KEY[s.passage .. ":" .. s.stage] = s
end

return {
  stages = STAGES,
  formInfo = FORM_INFO,
  formOrder = FORM_ORDER,
  find = function(passageId, stageNumber)
    return BY_KEY[tostring(passageId) .. ":" .. tostring(stageNumber)]
  end,
}
