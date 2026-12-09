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
	built = 1796849964,
	builtText = "2026-12-09 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Kugellblitz|spineshatter"] = { 8, 1, 45, 45 },
			["Panicspank|spineshatter"] = { 3, 5, -34, 45 },
			["Cocoma|spineshatter"] = { 1, 4, -26, 45 },
			["Forksache|spineshatter"] = { 1, 3, -20, 45 },
			["Nennx|spineshatter"] = { 1, 3, -17, 45 },
			["Nosoxx|thunderstrike"] = { 4, 0, 46, 45 },
			["Sonickan|thunderstrike"] = { 4, 0, 46, 45 },
			["Izabelyrg|spineshatter"] = { 0, 3, -53, 45 },
			["Milevabog|spineshatter"] = { 0, 3, -42, 45 },
			["Mfkaxx|spineshatter"] = { 2, 0, 20, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 8, 1, 41, 79 },
			["Kugellblitz|spineshatter"] = { 8, 1, 45, 45 },
			["Panicspank|spineshatter"] = { 3, 5, -34, 45 },
			["Cocoma|spineshatter"] = { 1, 4, -26, 45 },
			["Forksache|spineshatter"] = { 1, 3, -20, 45 },
			["Nennx|spineshatter"] = { 1, 3, -17, 45 },
			["Nosoxx|thunderstrike"] = { 4, 0, 46, 45 },
			["Sonickan|thunderstrike"] = { 4, 0, 46, 45 },
			["Izabelyrg|spineshatter"] = { 0, 3, -53, 45 },
			["Milevabog|spineshatter"] = { 0, 3, -42, 45 },
			["Mfkaxx|spineshatter"] = { 2, 0, 20, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 8, 1, 41, 79 },
			["Kugellblitz|spineshatter"] = { 8, 1, 45, 45 },
			["Panicspank|spineshatter"] = { 3, 5, -34, 45 },
			["Cocoma|spineshatter"] = { 1, 4, -26, 45 },
			["Forksache|spineshatter"] = { 1, 3, -20, 45 },
			["Nennx|spineshatter"] = { 1, 3, -17, 45 },
			["Nosoxx|thunderstrike"] = { 4, 0, 46, 45 },
			["Sonickan|thunderstrike"] = { 4, 0, 46, 45 },
			["Izabelyrg|spineshatter"] = { 0, 3, -53, 45 },
			["Milevabog|spineshatter"] = { 0, 3, -42, 45 },
			["Mfkaxx|spineshatter"] = { 2, 0, 20, 45 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 8, 1, 41, 79 },
			["Kugellblitz|spineshatter"] = { 8, 1, 45, 45 },
			["Panicspank|spineshatter"] = { 3, 5, -34, 45 },
			["Cocoma|spineshatter"] = { 1, 4, -26, 45 },
			["Forksache|spineshatter"] = { 1, 3, -20, 45 },
			["Nennx|spineshatter"] = { 1, 3, -17, 45 },
			["Nosoxx|thunderstrike"] = { 4, 0, 46, 45 },
			["Sonickan|thunderstrike"] = { 4, 0, 46, 45 },
			["Izabelyrg|spineshatter"] = { 0, 3, -53, 45 },
			["Milevabog|spineshatter"] = { 0, 3, -42, 45 },
			["Mfkaxx|spineshatter"] = { 2, 0, 20, 45 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 24, 25, -97, 79 },
			["Psychapote|spineshatter"] = { 19, 7, -86, 1305 },
			["Qusy|spineshatter"] = { 19, 7, 87, 1338 },
			["Hurtie|spineshatter"] = { 10, 9, 22, 1339 },
			["Zanven|spineshatter"] = { 10, 9, 22, 1339 },
			["Orcabrina|spineshatter"] = { 7, 9, -1, 1315 },
			["Sustanøn|spineshatter"] = { 7, 9, -1, 1317 },
			["Nimmsi|thunderstrike"] = { 8, 6, -48, 1417 },
			["Phukkhislife|thunderstrike"] = { 8, 6, -16, 1417 },
			["Nutcracky|spineshatter"] = { 7, 5, 46, 1349 },
			["Zazazazaa|spineshatter"] = { 6, 5, -39, 1408 },
			["Kugellblitz|spineshatter"] = { 8, 1, 45, 45 },
			["Mfkaxx|spineshatter"] = { 6, 3, 30, 45 },
			["Weatherboy|spineshatter"] = { 4, 5, -25, 1344 },
			["Panicspank|spineshatter"] = { 3, 5, -34, 45 },
			["Bananagram|spineshatter"] = { 5, 1, 50, 1305 },
			["Jaguár|spineshatter"] = { 5, 1, 48, 1305 },
			["Clivv|spineshatter"] = { 1, 4, 5, 1258 },
			["Cocoma|spineshatter"] = { 1, 4, -26, 45 },
			["Daisyqt|spineshatter"] = { 1, 4, 5, 1258 },
			["Lexingtón|spineshatter"] = { 5, 0, 14, 1268 },
			["Tiffins|spineshatter"] = { 5, 0, 14, 1269 },
			["Brubru|spineshatter"] = { 1, 3, -28, 1344 },
			["Forksache|spineshatter"] = { 1, 3, -20, 45 },
			["Nennx|spineshatter"] = { 1, 3, -17, 45 },
			["Nosoxx|thunderstrike"] = { 4, 0, 46, 45 },
			["Sonickan|thunderstrike"] = { 4, 0, 46, 45 },
			["Izabelyrg|spineshatter"] = { 0, 3, -53, 45 },
			["Milevabog|spineshatter"] = { 0, 3, -42, 45 },
			["Nøstun|spineshatter"] = { 1, 2, -17, 1305 },
			["Aethèl|spineshatter"] = { 1, 1, -7, 1313 },
		},
		[3] = {
			["Crabzxtrapzx|spineshatter"] = { 10, 0, 0, 1390 },
			["Jaydeenx|spineshatter"] = { 10, 0, 10, 1389 },
			["Jinzpri|spineshatter"] = { 10, 0, 65, 1389 },
			["Qpidqx|spineshatter"] = { 10, 0, 82, 1390 },
			["Tbchypè|spineshatter"] = { 10, 0, 10, 1305 },
			["Weatherboy|spineshatter"] = { 0, 1, -17, 1344 },
		},
	},
}

