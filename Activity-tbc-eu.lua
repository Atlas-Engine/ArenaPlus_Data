-- Who has been playing, written by tools\UpdateActivity.ps1. Do not edit by hand.
--
-- Built from the activity log the ladder pass keeps, which records a row each
-- time a character's win or loss count moves between two polls. It costs no
-- requests: every figure here was already paid for by that pass.
--
-- Keyed by the display name exactly as the leaderboard carries it, joined to
-- the log on the generator's side. Do NOT lowercase a name to look it up:
-- Lua's :lower() folds only A-Z and would miss every accented character.
--
-- [hours][bracket]["Name|realm"] = { won, lost, rating moved, minutes ago }
--
-- "Minutes ago" counts back from `built` below, not from now, and it is when
-- the character was last SEEN to have played rather than when they played.
-- The ladder is polled on a timer, so a game is noticed at the next poll --
-- accurate to fifteen minutes on Mists and to the hour on Anniversary.
ArenaPlusData = ArenaPlusData or {}
local ns = ArenaPlusData

ns.ACTIVITY_BY_REGION = ns.ACTIVITY_BY_REGION or {}

ns.ACTIVITY_BY_REGION["tbc-eu"] = {
	built = 1796853564,
	builtText = "2026-12-09 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Forksache|spineshatter"] = { 11, 6, 62, 17 },
			["Nennx|spineshatter"] = { 11, 6, 74, 14 },
			["Tomatohead|spineshatter"] = { 14, 2, -16, 28 },
			["Darkmid|spineshatter"] = { 10, 2, 56, 27 },
			["Izabelyrg|spineshatter"] = { 7, 5, 3, 9 },
			["Pinkwidow|spineshatter"] = { 7, 5, -20, 28 },
			["Aespo|spineshatter"] = { 5, 6, -110, 30 },
			["Cocoma|spineshatter"] = { 0, 9, -68, 43 },
			["Enhbeastx|spineshatter"] = { 3, 6, -31, 43 },
			["Nosoxx|thunderstrike"] = { 3, 6, -26, 52 },
			["Nutcracky|spineshatter"] = { 3, 6, -28, 45 },
			["Sonickan|thunderstrike"] = { 3, 6, -26, 49 },
			["Mfkaxx|spineshatter"] = { 2, 0, 15, 32 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Forksache|spineshatter"] = { 12, 9, 42, 17 },
			["Nennx|spineshatter"] = { 12, 9, 57, 14 },
			["Tomatohead|spineshatter"] = { 14, 2, -16, 28 },
			["Izabelyrg|spineshatter"] = { 7, 8, -50, 9 },
			["Cocoma|spineshatter"] = { 1, 13, -94, 43 },
			["Nosoxx|thunderstrike"] = { 7, 6, 20, 52 },
			["Sonickan|thunderstrike"] = { 7, 6, 20, 49 },
			["Darkmid|spineshatter"] = { 10, 2, 56, 27 },
			["Pinkwidow|spineshatter"] = { 7, 5, -20, 28 },
			["Aespo|spineshatter"] = { 5, 6, -110, 30 },
			["Carrÿ|spineshatter"] = { 8, 1, 41, 139 },
			["Enhbeastx|spineshatter"] = { 3, 6, -31, 43 },
			["Kugellblitz|spineshatter"] = { 8, 1, 45, 105 },
			["Nutcracky|spineshatter"] = { 3, 6, -28, 45 },
			["Panicspank|spineshatter"] = { 3, 5, -34, 105 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 32 },
			["Milevabog|spineshatter"] = { 0, 3, -42, 105 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Forksache|spineshatter"] = { 12, 9, 42, 17 },
			["Nennx|spineshatter"] = { 12, 9, 57, 14 },
			["Tomatohead|spineshatter"] = { 14, 2, -16, 28 },
			["Izabelyrg|spineshatter"] = { 7, 8, -50, 9 },
			["Cocoma|spineshatter"] = { 1, 13, -94, 43 },
			["Nosoxx|thunderstrike"] = { 7, 6, 20, 52 },
			["Sonickan|thunderstrike"] = { 7, 6, 20, 49 },
			["Darkmid|spineshatter"] = { 10, 2, 56, 27 },
			["Pinkwidow|spineshatter"] = { 7, 5, -20, 28 },
			["Aespo|spineshatter"] = { 5, 6, -110, 30 },
			["Carrÿ|spineshatter"] = { 8, 1, 41, 139 },
			["Enhbeastx|spineshatter"] = { 3, 6, -31, 43 },
			["Kugellblitz|spineshatter"] = { 8, 1, 45, 105 },
			["Nutcracky|spineshatter"] = { 3, 6, -28, 45 },
			["Panicspank|spineshatter"] = { 3, 5, -34, 105 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 32 },
			["Milevabog|spineshatter"] = { 0, 3, -42, 105 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Forksache|spineshatter"] = { 12, 9, 42, 17 },
			["Nennx|spineshatter"] = { 12, 9, 57, 14 },
			["Tomatohead|spineshatter"] = { 14, 2, -16, 28 },
			["Izabelyrg|spineshatter"] = { 7, 8, -50, 9 },
			["Cocoma|spineshatter"] = { 1, 13, -94, 43 },
			["Nosoxx|thunderstrike"] = { 7, 6, 20, 52 },
			["Sonickan|thunderstrike"] = { 7, 6, 20, 49 },
			["Darkmid|spineshatter"] = { 10, 2, 56, 27 },
			["Pinkwidow|spineshatter"] = { 7, 5, -20, 28 },
			["Aespo|spineshatter"] = { 5, 6, -110, 30 },
			["Carrÿ|spineshatter"] = { 8, 1, 41, 139 },
			["Enhbeastx|spineshatter"] = { 3, 6, -31, 43 },
			["Kugellblitz|spineshatter"] = { 8, 1, 45, 105 },
			["Nutcracky|spineshatter"] = { 3, 6, -28, 45 },
			["Panicspank|spineshatter"] = { 3, 5, -34, 105 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 32 },
			["Milevabog|spineshatter"] = { 0, 3, -42, 105 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 24, 25, -97, 139 },
			["Psychapote|spineshatter"] = { 19, 7, -86, 1365 },
			["Qusy|spineshatter"] = { 19, 7, 87, 1398 },
			["Forksache|spineshatter"] = { 12, 9, 42, 17 },
			["Nennx|spineshatter"] = { 12, 9, 57, 14 },
			["Nutcracky|spineshatter"] = { 10, 11, 18, 45 },
			["Hurtie|spineshatter"] = { 10, 9, 22, 1399 },
			["Zanven|spineshatter"] = { 10, 9, 22, 1399 },
			["Orcabrina|spineshatter"] = { 7, 9, -1, 1375 },
			["Tomatohead|spineshatter"] = { 14, 2, -16, 28 },
			["Izabelyrg|spineshatter"] = { 7, 8, -50, 9 },
			["Cocoma|spineshatter"] = { 1, 13, -94, 43 },
			["Nosoxx|thunderstrike"] = { 7, 6, 20, 52 },
			["Sonickan|thunderstrike"] = { 7, 6, 20, 49 },
			["Darkmid|spineshatter"] = { 10, 2, 56, 27 },
			["Pinkwidow|spineshatter"] = { 7, 5, -20, 28 },
			["Aespo|spineshatter"] = { 5, 6, -110, 30 },
			["Mfkaxx|spineshatter"] = { 8, 3, 45, 32 },
			["Enhbeastx|spineshatter"] = { 3, 6, -31, 43 },
			["Kugellblitz|spineshatter"] = { 8, 1, 45, 105 },
			["Sustanøn|spineshatter"] = { 3, 6, -29, 1377 },
			["Weatherboy|spineshatter"] = { 4, 5, -25, 1404 },
			["Panicspank|spineshatter"] = { 3, 5, -34, 105 },
			["Bananagram|spineshatter"] = { 5, 1, 50, 1365 },
			["Jaguár|spineshatter"] = { 5, 1, 48, 1365 },
			["Clivv|spineshatter"] = { 1, 4, 5, 1318 },
			["Daisyqt|spineshatter"] = { 1, 4, 5, 1318 },
			["Lexingtón|spineshatter"] = { 5, 0, 14, 1328 },
			["Tiffins|spineshatter"] = { 5, 0, 14, 1329 },
			["Brubru|spineshatter"] = { 1, 3, -28, 1404 },
			["Milevabog|spineshatter"] = { 0, 3, -42, 105 },
			["Nøstun|spineshatter"] = { 1, 2, -17, 1365 },
			["Aethèl|spineshatter"] = { 1, 1, -7, 1373 },
		},
		[3] = {
			["Tbchypè|spineshatter"] = { 10, 0, 10, 1365 },
			["Weatherboy|spineshatter"] = { 0, 1, -17, 1404 },
		},
	},
}

