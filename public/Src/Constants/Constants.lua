-- Shared randomization utility for contextual cycling
ExpressYourElf.Constants = {}

ExpressYourElf.Constants.Class = {
  DeathKnight = "Death Knight",
  DemonHunter = "Demon Hunter",
  Druid = "Druid",
  Evoker = "Evoker",
  Hunter = "Hunter",
  Mage = "Mage",
  Monk = "Monk",
  Paladin = "Paladin",
  Priest = "Priest",
  Rogue = "Rogue",
  Shaman = "Shaman",
  Warlock = "Warlock",
  Warrior = "Warrior",
}

ExpressYourElf.Constants.Race = {
  -- Alliance
  DarkIronDwarf = "Dark Iron Dwarf",
  Draenei = "Draenei",
  Dwarf = "Dwarf",
  Gnome = "Gnome",
  Human = "Human",
  KulTiran = "Kul Tiran",
  LightforgedDraenei = "Lightforged Draenei",
  Mechagnome = "Mechagnome",
  NightElf = "Night Elf",
  VoidElf = "Void Elf",
  Worgen = "Worgen",

  -- Horde
  BloodElf = "Blood Elf",
  Goblin = "Goblin",
  HighmountainTauren = "Highmountain Tauren",
  MagharOrc = "Mag'har Orc",
  Nightborne = "Nightborne",
  Orc = "Orc",
  Tauren = "Tauren",
  Troll = "Troll",
  Undead = "Undead",
  Vulpera = "Vulpera",
  ZandalariTroll = "Zandalari Troll",

  -- Neutral
  Dracthyr = "Dracthyr",
  Earthen = "Earthen",
  Haranir = "Haranir",
  Pandaren = "Pandaren",
  Skyborne = "Skyborne", -- WoW: Forever

  -- Aliases / Client API variants used in codebases
  Gilnean = "Gilnean", -- Worgen human form
  Scourge = "Scourge", -- Undead API fileName
  HighOrderSkyborne = "High Order Skyborne", -- WoW: Forever Alliance Skyborne
  WindshaperSkyborne = "Windshaper Skyborne", -- WoW: Forever Horde Skyborne
}

ExpressYourElf.Constants.Creatures = {
  Bat = "Bat",
  Bear = "Bear",
  BirdOfPrey = "Bird of Prey",
  Boar = "Boar",
  CarrionBird = "Carrion Bird",
  Cat = "Cat",
  Chimaera = "Chimaera",
  CoreHound = "Core Hound",
  Crab = "Crab",
  Crocolisk = "Crocolisk",
  Devilsaur = "Devilsaur",
  Doomguard = "Doomguard",
  Dragonhawk = "Dragonhawk",
  Felguard = "Felguard",
  Felhunter = "Felhunter",
  Ghoul = "Ghoul",
  Gorilla = "Gorilla",
  Hyena = "Hyena",
  Imp = "Imp",
  Moth = "Moth",
  NetherRay = "Nether Ray",
  Raptor = "Raptor",
  Ravager = "Ravager",
  RemoteControl = "Remote Control",
  Rhino = "Rhino",
  Scorpid = "Scorpid",
  Serpent = "Serpent",
  Silithid = "Silithid",
  Spider = "Spider",
  SpiritBeast = "Spirit Beast",
  Sporebat = "Sporebat",
  Succubus = "Succubus",
  Tallstrider = "Tallstrider",
  Turtle = "Turtle",
  Voidwalker = "Voidwalker",
  WarpStalker = "Warp Stalker",
  Wasp = "Wasp",
  WindSerpent = "Wind Serpent",
  Wolf = "Wolf",
  Worm = "Worm",
}

-- Creature types, as returned by UnitCreatureType()
ExpressYourElf.Constants.CreatureType = {
  Beast = "Beast",
  Dragonkin = "Dragonkin",
  Demon = "Demon",
  Elemental = "Elemental",
  Giant = "Giant",
  Undead = "Undead",
  Humanoid = "Humanoid",
  Critter = "Critter",
  Mechanical = "Mechanical",
  NotSpecified = "Not specified",
  Totem = "Totem",
  NonCombatPet = "Non-combat Pet",
  GasCloud = "Gas Cloud",
}