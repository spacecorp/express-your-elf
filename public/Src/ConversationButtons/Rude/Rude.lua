-- init
ExpressYourElf.IAmRude = {}
local Class = ExpressYourElf.Constants.Class
local Race = ExpressYourElf.Constants.Race

function ExpressYourElf.IAmRude.GetMessage(
playerName,
  playerGender,
  playerClass,
  playerRace,
  playerLevel,
  playerManWoman,
  playerGuyGirl,
  targetName,
  targetGender,
  targetClass,
  targetRace,
  targetLevel,
  targetManWoman,
  targetGuyGirl,
  targetPoppaMomma
)
  local oppositeSex = "girls"
  local targetHisHer = "her"
  local targetHeShe = "she"
  local targetCowGirlBoy = "cowgirl"

  -- dateFormat
  local rawTime = date("*t")
  local d = {
    day = rawTime.day,
    month = rawTime.month,
    year = rawTime.year,
  }

  if (playerGender == "male") then
    oppositeSex = "guys"
    targetHisHer = "his"
  end

  if (targetGender == "male") then
    targetHeShe = "he"
    targetCowGirlBoy = "cowboy"
  end
  -- common
  local pickedLine
  local rudeLines =
    {
      "${targetName}, You're a son of a motherless ogre.",
      "${targetName}, I don't know what your problem is, but i bet it's hard to pronounce.",
      "I was going to give you a nasty look, ${targetName}, but I see you already have one.",
      "I am not insulting you, ${targetName}, I am describing you.",
      "I hope the rest of your day is as pleasant as you are, ${targetName}.",
      "${targetName}, It looks like your face was hit by ragnaros’ hammer.",
      "${targetName}, Letting you respawn was just a bug.",
      "${targetName} is a walking advertisement why a gnome and a tauren should never get it on.",
      "I bet ${targetName}'s parents are siblings.",
      "You look like you read books for fun.",
      "Watching ${targetName} try to pvp is like watching a cat trying to dance.",
      "${targetName}, I would challenge you to a battle of wits, but I see you are unarmed.",
      "${targetName}, I would call you a tool, but even they serve a purpose.",
      "Watching ${targetName} trying to doing stuff is always hilarious.",
      "Go ahead, ${targetName}, tell them everything you know. It'll only take 10 seconds.",
      "${targetName} is not stupid, just possessed by a retarded ghost.",
      "I don't think ${targetName} is a fool. But then what's MY opinion against millions of other ${targetRace}s...",
      "So, a thought crossed ${targetName}'s mind. It must have been a long and lonely journey.",
      "${targetName}, Some day you will find yourself - and wish you hadn't!",
      "Thank you ${targetName}. We're all refreshed and challenged by your unique point of view.",
      "Any connection between ${targetName}'s reality and mine is purely coincidental.",
      "I like you, ${targetName}. You remind me of when I was young and stupid.",
      "${targetName} sounds reasonable... Time to up my medication.",
      "Sorry ${targetName}, I don’t have the energy to pretend to like you today.",
      "${targetName}, you know they can hear you, right?",
      "I want to live like Donald Duck, ${targetName}. Without pants, and without you.",
      "${targetName}, please cancel my subscription to your issues.",
      "Everyone’s entitled to act stupid once in a while, but ${targetName} is really abusing the privilege.",
      "Mirrors don’t lie, and lucky for ${targetName}, they also don’t laugh.",
      "${targetName}, believe in yourself. Someone has to.",
      "You may have noticed ${targetName}'s superpower. It’s invisibility.",
      "Yours is a face that only a mother and a friend like could love. You'd better find some friends soon.",
      "You still look 75 from a distance!",
      "Are you a fire alarm? Because you're loud and obnoxious, and it seems like you're here to ruin the moment.",
      "I'm not saying ${targetName} is stupid, but I would unplug ${targetHisHer} life support to charge my phone.",
      "Nobody’s remembering ${targetName} now.",
      "${targetName}, you look like you were drawn with my left hand.",
      "May ${targetName}'s sword rust and your spells fizzle!",
      "I’d rather dine with a murloc than share a battlefield with ${targetName}.",
      "${targetName}'s brain must be enchanted with ignorance!",
      "${targetName} has the grace of a gnome in a dragon's lair.",
      "Have you seen how ${targetName} walks? It looks like one of those electric toy dogs that just walk backwards",
      "${targetName} couldn’t negotiate ${targetHisHer} way out of a draenei’s market stall.",
      "${targetName}'s presence is a blight upon this world, more vile than any plague.",
      "Even a trogg has more intelligence than ${targetName}.",
      "${targetName}, you look like you could fail a DNA test.",
      "I’d rather face a hundred kobolds than hear another word from ${targetName}.",
      "${targetName} couldn’t lead a raid of worgen into a meat locker.",
      "I’d sooner trust a forsaken with my soul than rely on ${targetName}'s tactics.",
      "I never attacked ${targetName} on looks, and believe me, there's plenty of subject matter right there.",
      "I can’t say I’ve seen ${targetName} actively, but I sure notice when ${targetHeShe} is not around.",
    }

  --christmas
  if ((d.month == 12 and d.day == 24) or (d.month == 12 and d.day == 25)) then
    table.insert(rudeLines, "Merry Christmas, ${targetName}. I hope you get coal in your stocking.")
    table.insert(rudeLines, "Even my old stocking is looking more alive than ${targetName}.")
  end

  -- valentine
  if ((d.month == 2 and d.day == 13) or (d.month == 2 and d.day == 14)) then
    table.insert(
      rudeLines,
      "Happy Valentine's Day, ${targetName}. I hope you get a box of chocolates with a toothpick in it."
    )
    table.insert(
      rudeLines,
      "I hope you get a box of chocolates with a toothpick in it, ${targetName}."
    )
  end

  -- eastern
  if ((d.month == 4 and d.day == 4) or (d.month == 4 and d.day == 5)) then
    table.insert(
      rudeLines,
      "Happy Easter, ${targetName}. I hope you get a chocolate bunny with a bite taken out of it."
    )
    table.insert(
      rudeLines,
      "I hope you get a chocolate bunny with a bite taken out of it, ${targetName}."
    )
  end

  -- halloween
  if ((d.month == 10 and d.day == 30) or (d.month == 10 and d.day == 31)) then  end

  -- New Year's Day
  if (d.month == 1 and d.day == 1) then  end

  -- Epiphany / Three Kings' Day
  if (d.month == 1 and d.day == 6) then  end

  -- Valentine's Day
  if (d.month == 2 and d.day == 14) then  end

  -- International Women's Day
  if (d.month == 3 and d.day == 8) then  end

  -- St. Patrick's Day
  if (d.month == 3 and d.day == 17) then  end

  -- April Fools' Day
  if (d.month == 4 and d.day == 1) then  end

  -- Earth Day
  if (d.month == 4 and d.day == 22) then  end

  -- International Workers' Day / May Day
  if (d.month == 5 and d.day == 1) then  end

  -- Star Wars Day
  if (d.month == 5 and d.day == 4) then  end

  -- Pride Day
  if (d.month == 6 and d.day == 28) then  end

  -- Independence Day (US)
  if (d.month == 7 and d.day == 4) then  end

  -- Bastille Day (France)
  if (d.month == 7 and d.day == 14) then  end

  -- International Cat Day
  if (d.month == 8 and d.day == 8) then  end

  -- Halloween
  if (d.month == 10 and d.day == 31) then  end

  -- Guy Fawkes Night (UK)
  if (d.month == 11 and d.day == 5) then  end

  -- Remembrance Day / Veterans Day
  if (d.month == 11 and d.day == 11) then  end

  -- Thanksgiving (US, ~4th Thursday of November)
  if (d.month == 11 and d.day >= 22 and d.day <= 28) then  end

  -- New Year's Eve
  if (d.month == 12 and d.day == 31) then  end

  if (not targetRace == Race.Troll or not targetRace == Race.ZandalariTroll) then
    table.insert(rudeLines, "${targetName}'s wit is as sharp as a Troll’s dullest spear.")
  end

  if (targetRace == Race.Dracthyr) then
    table.insert(
      rudeLines,
      "Calling ${targetName} a dragon is not only an insult, it's also a fact!"
    )
    table.insert(rudeLines, "${targetName}'s scales only hide the fact ${targetHeShe} is a coward.")
    table.insert(
      rudeLines,
      "I bet ${targetName}'s parents never watched 'How to train your dragon'."
    )
  end

  if (targetRace == Race.Earthen) then
    table.insert(rudeLines, "Even a rock has more charm than ${targetName}.")
    table.insert(rudeLines, "${targetName}, You look like a great stepping stone (earthen).")
  end

  if (playerClass == Class.Shaman or playerClass == Class.Warrior or playerClass == Class.Paladin) then
    table.insert(rudeLines, "${targetName}'s combat skills are as effective as a wet paper shield.")
  end

  if (targetRace == Race.Worgen or targetRace == Race.Gilnean or targetRace == Race.Tauren or targetRace == Race.Vulpera or targetRace == Race.Pandaren or targetRace == Race.HighmountainTauren) then
    table.insert(
      rudeLines,
      "You’re intelligence only comes from the symbiotic relationship with the flees you carry."
    )
  end

  if (targetRace == Race.Pandaren) then
    table.insert(rudeLines, "I bet ${targetName} is the only one who can get drunk on tea.")
    table.insert(rudeLines, "Look at ${targetName}, no wonder Pandaren are close to extinct.")
    table.insert(
      rudeLines,
      "The only reason why we let ${targetName} in our faction is because Pandaren are cute when they randomly roll over, trying to play."
    )
  end

  if (targetRace == Race.Nightborne or targetRace == Race.BloodElf or targetRace == Race.VoidElf or targetRace == Race.NightElf or targetRace == Race.Haranir) then
    table.insert(rudeLines, "Ew. ${targetName}'s ears are so big, it is full of earwax.")
  end

  local targetFirstName = ExpressYourElf.Helpers.GetFirstName(targetName)
  local playerFirstName = ExpressYourElf.Helpers.GetFirstName(playerName)
  if (targetFirstName == "Monnah" or targetFirstName == "Sueyen" or targetFirstName == "Subzie" or playerFirstName == "Monnah" or playerFirstName == "Darkrider" or playerFirstName == "Suyen" or playerFirstName == "Suekiyaki" or targetFirstName == "Subzie" or targetFirstName == "Lightzie" or targetFirstName == "Monnah") then
    table.insert(rudeLines, "${targetName}, Pannekoek!")
  end

  if (targetRace == Race.LightforgedDraenei or targetRace == Race.Draenei) then
    table.insert(
      rudeLines,
      "Let me guess, ${targetName}... you're the first person in your family without a tail?"
    )
  end

  if (targetRace == Race.Dracthyr) then
    table.insert(
      rudeLines,
      "Calling ${targetName} a dragon is not only an insult, it's also a fact!"
    )
    table.insert(rudeLines, "I bet ${targetName} hatches chickens instead of dragons.")
  end

  if (targetClass == Class.Mage) then
    table.insert(rudeLines, "${targetName} is as useful as a broken wand in a magic duel.")
    table.insert(
      rudeLines,
      "You call that magic, ${targetName}? I’ve seen more impressive spells in a goblin’s firework show."
    )
  end

  if (targetClass == Class.Mage or targetClass == Class.Priest or targetClass == Class.Shaman or targetClass == Class.Warlock) then
    table.insert(
      rudeLines,
      "All that intellect what is on ${targetName}'s gear doesn’t boost any intellect in the skull, unfortunately."
    )
  end

  if (targetClass == Class.Warlock or targetClass == Class.DemonHunter) then
    table.insert(
      rudeLines,
      "The Fel really did a number on you, ${targetName}. Luckily for you, you don't even know what numbers are."
    )
  end

  if (targetClass == Class.Warlock or targetRace == Race.VoidElf) then
    table.insert(
      rudeLines,
      "The void never drained the sanity on ${targetName}, because there was none to begin with."
    )
  end

  if (targetClass == Class.Druid) then
    table.insert(rudeLines, "${targetName}, do you still love nature, despite what it did to you?")
    table.insert(rudeLines, "I’d slap ${targetName}, but that would be animal abuse.")
  end

  if (targetRace == Race.Tauren or targetRace == Race.HighmountainTauren) then
    table.insert(
      rudeLines,
      "I've never seen a ${targetCowGirlBoy} like ${targetName}, line dancing so badly."
    )
  end

  if (targetClass == Class.Druid or targetRace == Race.Tauren or targetRace == Race.HighmountainTauren or targetRace == Race.Worgen or targetRace == Race.Gilnean or targetRace == Race.Vulpera) then
    table.insert(rudeLines, "Is That... Fur? Coming Out Of Your Ears?")
    table.insert(rudeLines, "You'll make a fine rug, ${targetName}!")
  end

  -- Mature content
  if ExpressYourElfVars.allowYoMamaContent then
    table.insert(
      rudeLines,
      "Yo mama's so fat, when she fell off the Lich King's throne, she got a 10"
    )
    table.insert(
      rudeLines,
      "Yo mama's so fat, I got my leatherworking from 0 to 600 making her belt."
    )

    if (targetClass == Class.Mage) then
      table.insert(
        rudeLines,
        "Yo mama's so fat, when she blinks, she teleports to the next continent."
      )
      table.insert(rudeLines, "Yo mama is so fat when she casts Frost Nova, it causes an ice age.")
    end

    if (playerClass == Class.DemonHunter) then
      table.insert(rudeLines, "Yo mama is so fat even Illidan wasn't prepared!")
    end

    if (playerClass == Class.Rogue) then
      table.insert(
        rudeLines,
        "Yo mama is so fat, when I try to shadowstep her, I get a server transfer."
      )
      table.insert(rudeLines, "Yo mama is so fat when I shadowstepped her, I got a loading screen.")
    end

    if (playerClass == Class.Druid) then
      table.insert(rudeLines, "Yo mama's so fat, I got stuck in the Emerald Dream.")
    end

    if (playerClass == Class.Shaman) then
      table.insert(rudeLines, "Yo mama's so fat, my chain lightning hit her twice.")
      table.insert(
        rudeLines,
        "Yo mama so fat, my Earth Shield ran out before it made a single orbit"
      )
    end

    if (playerClass == Class.Warlock) then
      table.insert(rudeLines, "Yo mama so fat, it takes 5 warlocks to summon her.")
      table.insert(
        rudeLines,
        "Yo mama so fat, I had to grease the portal and conjure some mana cakes on the other side just to get her through."
      )
    end
  end

  -- randomize result
  pickedLine = ExpressYourElf.RandomizeUtil.GetRandomized("rude", rudeLines, targetName)

  local parsedLine = ExpressYourElf.Helpers.parseText(pickedLine, {
    playerName = playerName,
    playerGender = playerGender,
    playerClass = playerClass,
    playerRace = playerRace,
    playerLevel = playerLevel,
    playerManWoman = playerManWoman,
    playerGuyGirl = playerGuyGirl,
    targetName = targetName,
    targetGender = targetGender,
    targetClass = targetClass,
    targetRace = targetRace,
    targetLevel = targetLevel,
    targetManWoman = targetManWoman,
    targetGuyGirl = targetGuyGirl,
    targetPoppaMomma = targetPoppaMomma,
    targetHeShe = targetHeShe,
    targetHisHer = targetHisHer,
    oppositeSex = oppositeSex,
    targetCowGirlBoy = targetCowGirlBoy,
  })

  if #parsedLine > 254 then
    ExpressYourElf.RandomizeUtil.ResetContext("rude")
    return ExpressYourElf.IAmRude.GetMessage(
      playerName,
      playerGender,
      playerClass,
      playerRace,
      playerLevel,
      playerManWoman,
      playerGuyGirl,
      targetName,
      targetGender,
      targetClass,
      targetRace,
      targetLevel,
      targetManWoman,
      targetGuyGirl,
      targetPoppaMomma
    )
  end

  return parsedLine
end

function ExpressYourElf.IAmRude.run()
  if (UnitFullName("target") and UnitPlayerControlled("target")) then
    local playerName, playerGender, playerClass, playerRace, playerLevel =
      ExpressYourElf.Helpers.GetPlayerInformation()
    local targetName, targetGender, targetClass, targetRace, targetLevel =
      ExpressYourElf.Helpers.GetTargetInformation()

    local playerGuyGirl = ExpressYourElf.Helpers.GetGuyGirl(playerGender)
    local playerManWoman = ExpressYourElf.Helpers.GetManWoman(playerGender)
    local targetGuyGirl = ExpressYourElf.Helpers.GetGuyGirl(targetGender)
    local targetManWoman = ExpressYourElf.Helpers.GetManWoman(targetGender)
    local targetPoppaMomma = ExpressYourElf.Helpers.GetPoppaMomma(targetGender)
    local rudeLine =
      ExpressYourElf.IAmRude.GetMessage(
        playerName,
        playerGender,
        playerClass,
        playerRace,
        playerLevel,
        playerManWoman,
        playerGuyGirl,
        targetName,
        targetGender,
        targetClass,
        targetRace,
        targetLevel,
        targetManWoman,
        targetGuyGirl,
        targetPoppaMomma
      )

    local emotes =
      {
        "THREATEN",
        "DOOM",
        "RUDE",
        "ANGRY",
        "BARK",
        "BITE",
        "BORED",
        "FROWN",
        "GLOAT",
        "INSULT",
        "MOCK",
        "MOON",
        "SHOO",
        "PITY",
        "RASP",
        "SLAP",
        "SIGH",
        "TAUNT",
        "YAWN",
        "DOH",
        "DISSAPOINTMENT",
        "GROAN",
      }

    if (rudeLine ~= nil) then
      local randomEmote = emotes[fastrandom(1, #emotes)]

      DoEmote(randomEmote, "")
      C_ChatInfo.SendChatMessage(rudeLine, "SAY", nil, index)
    end
  end
end
