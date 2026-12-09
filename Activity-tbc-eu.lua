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
	built = 1796857160,
	builtText = "2026-12-09 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Ilovejade|spineshatter"] = { 1, 0, 4, 50 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Forksache|spineshatter"] = { 12, 9, 42, 77 },
			["Nennx|spineshatter"] = { 12, 9, 57, 74 },
			["Tomatohead|spineshatter"] = { 14, 2, -16, 88 },
			["Izabelyrg|spineshatter"] = { 7, 8, -50, 68 },
			["Cocoma|spineshatter"] = { 1, 13, -94, 103 },
			["Nosoxx|thunderstrike"] = { 7, 6, 20, 112 },
			["Sonickan|thunderstrike"] = { 7, 6, 20, 109 },
			["Darkmid|spineshatter"] = { 10, 2, 56, 87 },
			["Pinkwidow|spineshatter"] = { 7, 5, -20, 88 },
			["Aespo|spineshatter"] = { 5, 6, -110, 90 },
			["Enhbeastx|spineshatter"] = { 3, 6, -31, 103 },
			["Kugellblitz|spineshatter"] = { 8, 1, 45, 165 },
			["Nutcracky|spineshatter"] = { 3, 6, -28, 105 },
			["Panicspank|spineshatter"] = { 3, 5, -34, 165 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 92 },
			["Milevabog|spineshatter"] = { 0, 3, -42, 165 },
			["Ilovejade|spineshatter"] = { 1, 0, 4, 50 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Forksache|spineshatter"] = { 12, 9, 42, 77 },
			["Nennx|spineshatter"] = { 12, 9, 57, 74 },
			["Tomatohead|spineshatter"] = { 14, 2, -16, 88 },
			["Izabelyrg|spineshatter"] = { 7, 8, -50, 68 },
			["Cocoma|spineshatter"] = { 1, 13, -94, 103 },
			["Nosoxx|thunderstrike"] = { 7, 6, 20, 112 },
			["Sonickan|thunderstrike"] = { 7, 6, 20, 109 },
			["Darkmid|spineshatter"] = { 10, 2, 56, 87 },
			["Pinkwidow|spineshatter"] = { 7, 5, -20, 88 },
			["Aespo|spineshatter"] = { 5, 6, -110, 90 },
			["Carrÿ|spineshatter"] = { 8, 1, 41, 199 },
			["Enhbeastx|spineshatter"] = { 3, 6, -31, 103 },
			["Kugellblitz|spineshatter"] = { 8, 1, 45, 165 },
			["Nutcracky|spineshatter"] = { 3, 6, -28, 105 },
			["Panicspank|spineshatter"] = { 3, 5, -34, 165 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 92 },
			["Milevabog|spineshatter"] = { 0, 3, -42, 165 },
			["Ilovejade|spineshatter"] = { 1, 0, 4, 50 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Forksache|spineshatter"] = { 12, 9, 42, 77 },
			["Nennx|spineshatter"] = { 12, 9, 57, 74 },
			["Tomatohead|spineshatter"] = { 14, 2, -16, 88 },
			["Izabelyrg|spineshatter"] = { 7, 8, -50, 68 },
			["Cocoma|spineshatter"] = { 1, 13, -94, 103 },
			["Nosoxx|thunderstrike"] = { 7, 6, 20, 112 },
			["Sonickan|thunderstrike"] = { 7, 6, 20, 109 },
			["Darkmid|spineshatter"] = { 10, 2, 56, 87 },
			["Pinkwidow|spineshatter"] = { 7, 5, -20, 88 },
			["Aespo|spineshatter"] = { 5, 6, -110, 90 },
			["Carrÿ|spineshatter"] = { 8, 1, 41, 199 },
			["Enhbeastx|spineshatter"] = { 3, 6, -31, 103 },
			["Kugellblitz|spineshatter"] = { 8, 1, 45, 165 },
			["Nutcracky|spineshatter"] = { 3, 6, -28, 105 },
			["Panicspank|spineshatter"] = { 3, 5, -34, 165 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 92 },
			["Milevabog|spineshatter"] = { 0, 3, -42, 165 },
			["Ilovejade|spineshatter"] = { 1, 0, 4, 50 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 24, 25, -97, 199 },
			["Psychapote|spineshatter"] = { 19, 7, -86, 1425 },
			["Forksache|spineshatter"] = { 12, 9, 42, 77 },
			["Nennx|spineshatter"] = { 12, 9, 57, 74 },
			["Orcabrina|spineshatter"] = { 7, 9, -1, 1435 },
			["Tomatohead|spineshatter"] = { 14, 2, -16, 88 },
			["Izabelyrg|spineshatter"] = { 7, 8, -50, 68 },
			["Cocoma|spineshatter"] = { 1, 13, -94, 103 },
			["Nosoxx|thunderstrike"] = { 7, 6, 20, 112 },
			["Sonickan|thunderstrike"] = { 7, 6, 20, 109 },
			["Darkmid|spineshatter"] = { 10, 2, 56, 87 },
			["Pinkwidow|spineshatter"] = { 7, 5, -20, 88 },
			["Aespo|spineshatter"] = { 5, 6, -110, 90 },
			["Enhbeastx|spineshatter"] = { 3, 6, -31, 103 },
			["Kugellblitz|spineshatter"] = { 8, 1, 45, 165 },
			["Nutcracky|spineshatter"] = { 3, 6, -28, 105 },
			["Sustanøn|spineshatter"] = { 3, 6, -29, 1437 },
			["Panicspank|spineshatter"] = { 3, 5, -34, 165 },
			["Bananagram|spineshatter"] = { 5, 1, 50, 1425 },
			["Jaguár|spineshatter"] = { 5, 1, 48, 1425 },
			["Clivv|spineshatter"] = { 1, 4, 5, 1378 },
			["Daisyqt|spineshatter"] = { 1, 4, 5, 1378 },
			["Lexingtón|spineshatter"] = { 5, 0, 14, 1387 },
			["Tiffins|spineshatter"] = { 5, 0, 14, 1389 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 92 },
			["Milevabog|spineshatter"] = { 0, 3, -42, 165 },
			["Nøstun|spineshatter"] = { 1, 2, -17, 1425 },
			["Aethèl|spineshatter"] = { 1, 1, -7, 1433 },
			["Ilovejade|spineshatter"] = { 1, 0, 4, 50 },
		},
		[3] = {
			["Tbchypè|spineshatter"] = { 10, 0, 10, 1425 },
		},
	},
}

