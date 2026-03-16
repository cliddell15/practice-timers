-- Data/SpellMeta.lua: Per-spell color and sound overrides
-- Colors: red, orange, yellow, green, cyan, blue, purple, pink, white, neutral
-- Sounds: warning, alarm, alert, long, info
-- Default fallback (no entry): color = "yellow", sound = "alert"
-- Sourced from BigWigs boss module files.

PracticeTimers_SpellMeta = {

    -- Averzian
    [1249251] = { color = "red",    sound = "warning" }, -- Dark Upheaval
    [1262776] = { color = "orange", sound = "alarm"   }, -- Shadow's Advance
    [1280015] = { color = "purple", sound = "long"    }, -- Void Marked (Mythic only)
    [1249266] = { color = "yellow", sound = "alert"   }, -- Umbral Collapse
    [1262036] = { color = "red",    sound = "warning" }, -- Void Rupture
    [1261249] = { color = "orange", sound = "alarm"   }, -- Cosmic Eruption
    [1260712] = { color = "red",    sound = "warning" }, -- Oblivion's Wrath
    [1258880] = { color = "cyan",   sound = "long"    }, -- Void Fall

    -- Vorasius (spell IDs confirmed from BigWigs TheVoidspire/Vorasius.lua)
    [1256855] = { color = "red",    sound = "warning" }, -- Void Breath
    [1254199] = { color = "cyan",   sound = "long"    }, -- Parasite Expulsion
    [1241692] = { color = "yellow", sound = "alert"   }, -- Shadowclaw Slam
    [1260052] = { color = "orange", sound = "alarm"   }, -- Primordial Roar

    -- VaelgorAndEzzorak (from BigWigs_TheVoidspire/VaelgorAndEzzorak.lua)
    [1244221] = { color = "red",    sound = "warning" }, -- Dread Breath
    [1265131] = { color = "purple", sound = "alarm"   }, -- Vaelwing
    [1245391] = { color = "orange", sound = "alert"   }, -- Gloom
    [1244917] = { color = "orange", sound = "alarm"   }, -- Void Howl
    [1245645] = { color = "purple", sound = "alarm"   }, -- Rakfang

    -- Vanguard (from BigWigs_TheVoidspire/Vanguard.lua)
    [1246765] = { color = "red",    sound = "alert"   }, -- Divine Storm
    [1255738] = { color = "orange", sound = "alert"   }, -- Searing Radiance
    [1248449] = { color = "cyan",   sound = "alert"   }, -- Aura of Wrath
    [1246162] = { color = "cyan",   sound = "alert"   }, -- Aura of Devotion
    [1248710] = { color = "orange", sound = "alert"   }, -- Tyr's Wrath
    [1250839] = { color = "red",    sound = "alert"   }, -- Execution Sentence
    [1248451] = { color = "cyan",   sound = "alert"   }, -- Aura of Peace

    -- Salhadaar (from BigWigs_TheVoidspire/Salhadaar.lua)
    [1246175] = { color = "red",    sound = "warning" }, -- Cosmic Unraveling
    [1254081] = { color = "red",    sound = "warning" }, -- Fractured Projection

    -- Chimaerus (from BigWigs_TheDreamrift/Chimaerus.lua)
    [1245396] = { color = "red",    sound = "long"    }, -- Consume
    [1245452] = { color = "red",    sound = "long"    }, -- Corrupted Devastation
    [1245404] = { color = "red",    sound = "long"    }, -- Ravenous Dive
}
