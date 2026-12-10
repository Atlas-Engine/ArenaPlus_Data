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
	built = 1796936362,
	builtText = "2026-12-10 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Hanmeimei|spineshatter"] = { 13, 10, -33, 45 },
			["Bezikki|spineshatter"] = { 3, 7, -44, 4 },
			["Uweboll|spineshatter"] = { 3, 7, -41, 5 },
			["Druidcoachx|spineshatter"] = { 3, 6, -52, 45 },
			["Stupidänimal|spineshatter"] = { 5, 3, -38, 14 },
			["Tìes|spineshatter"] = { 5, 3, -17, 15 },
			["Carrÿ|spineshatter"] = { 5, 1, 37, 45 },
			["Lôlgroundit|spineshatter"] = { 3, 3, 0, 45 },
			["Nutcracky|spineshatter"] = { 4, 1, 41, 45 },
			["Iogaila|spineshatter"] = { 1, 0, 13, 45 },
			["Izabelyrg|spineshatter"] = { 1, 0, 8, 45 },
			["Kugellblitz|spineshatter"] = { 1, 0, 15, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Hanmeimei|spineshatter"] = { 13, 10, -33, 45 },
			["Trongodx|spineshatter"] = { 13, 10, -25, 63 },
			["Carrÿ|spineshatter"] = { 12, 3, 85, 45 },
			["Bezikki|spineshatter"] = { 3, 7, -44, 4 },
			["Kugellblitz|spineshatter"] = { 8, 2, 64, 45 },
			["Uweboll|spineshatter"] = { 3, 7, -41, 5 },
			["Delivers|spineshatter"] = { 3, 6, -35, 68 },
			["Druidcoachx|spineshatter"] = { 3, 6, -52, 45 },
			["Stupidänimal|spineshatter"] = { 5, 3, -38, 14 },
			["Tìes|spineshatter"] = { 5, 3, -17, 15 },
			["Lôlgroundit|spineshatter"] = { 3, 3, 0, 45 },
			["Nutcracky|spineshatter"] = { 4, 1, 41, 45 },
			["Brubru|spineshatter"] = { 2, 2, -22, 147 },
			["Itsrng|spineshatter"] = { 0, 3, -32, 108 },
			["Iogaila|spineshatter"] = { 1, 0, 13, 45 },
			["Izabelyrg|spineshatter"] = { 1, 0, 8, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Hanmeimei|spineshatter"] = { 13, 10, -33, 45 },
			["Trongodx|spineshatter"] = { 13, 10, -25, 63 },
			["Carrÿ|spineshatter"] = { 12, 3, 85, 45 },
			["Bezikki|spineshatter"] = { 3, 7, -44, 4 },
			["Kugellblitz|spineshatter"] = { 8, 2, 64, 45 },
			["Uweboll|spineshatter"] = { 3, 7, -41, 5 },
			["Delivers|spineshatter"] = { 3, 6, -35, 68 },
			["Druidcoachx|spineshatter"] = { 3, 6, -52, 45 },
			["Stupidänimal|spineshatter"] = { 5, 3, -38, 14 },
			["Tìes|spineshatter"] = { 5, 3, -17, 15 },
			["Lôlgroundit|spineshatter"] = { 3, 3, 0, 45 },
			["Nutcracky|spineshatter"] = { 4, 1, 41, 45 },
			["Brubru|spineshatter"] = { 2, 2, -22, 147 },
			["Itsrng|spineshatter"] = { 0, 3, -32, 108 },
			["Iogaila|spineshatter"] = { 1, 0, 13, 45 },
			["Izabelyrg|spineshatter"] = { 1, 0, 8, 45 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Hanmeimei|spineshatter"] = { 13, 10, -33, 45 },
			["Trongodx|spineshatter"] = { 13, 10, -25, 63 },
			["Carrÿ|spineshatter"] = { 12, 3, 85, 45 },
			["Bezikki|spineshatter"] = { 3, 7, -44, 4 },
			["Kugellblitz|spineshatter"] = { 8, 2, 64, 45 },
			["Uweboll|spineshatter"] = { 3, 7, -41, 5 },
			["Delivers|spineshatter"] = { 3, 6, -35, 68 },
			["Druidcoachx|spineshatter"] = { 3, 6, -52, 45 },
			["Stupidänimal|spineshatter"] = { 5, 3, -38, 14 },
			["Tìes|spineshatter"] = { 5, 3, -17, 15 },
			["Lôlgroundit|spineshatter"] = { 3, 3, 0, 45 },
			["Nutcracky|spineshatter"] = { 4, 1, 41, 45 },
			["Brubru|spineshatter"] = { 2, 2, -22, 147 },
			["Itsrng|spineshatter"] = { 0, 3, -32, 108 },
			["Schurkelade|spineshatter"] = { 1, 1, -19, 625 },
			["Iogaila|spineshatter"] = { 1, 0, 13, 45 },
			["Izabelyrg|spineshatter"] = { 1, 0, 8, 45 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 27, 14, 86, 45 },
			["Kugellblitz|spineshatter"] = { 23, 13, 73, 45 },
			["Hanmeimei|spineshatter"] = { 13, 10, -33, 45 },
			["Trongodx|spineshatter"] = { 13, 10, -25, 63 },
			["Orcabrina|spineshatter"] = { 7, 12, -50, 1284 },
			["Sustanøn|spineshatter"] = { 7, 12, -50, 1284 },
			["Forksache|spineshatter"] = { 11, 6, 62, 1397 },
			["Nennx|spineshatter"] = { 11, 6, 74, 1394 },
			["Skullords|spineshatter"] = { 6, 11, 7, 1346 },
			["Tomatohead|spineshatter"] = { 14, 2, -16, 1408 },
			["Hurtie|spineshatter"] = { 10, 5, 32, 1305 },
			["Zanven|spineshatter"] = { 10, 5, 32, 1305 },
			["Nutcracky|spineshatter"] = { 7, 7, 13, 45 },
			["Izabelyrg|spineshatter"] = { 8, 5, 11, 45 },
			["Darkmid|spineshatter"] = { 10, 2, 56, 1407 },
			["Pinkwidow|spineshatter"] = { 7, 5, -20, 1408 },
			["Aespo|spineshatter"] = { 5, 6, -110, 1410 },
			["Bezikki|spineshatter"] = { 3, 7, -44, 4 },
			["Uweboll|spineshatter"] = { 3, 7, -41, 5 },
			["Delivers|spineshatter"] = { 3, 6, -35, 68 },
			["Druidcoachx|spineshatter"] = { 3, 6, -52, 45 },
			["Enhbeastx|spineshatter"] = { 3, 6, -31, 1423 },
			["Nosoxx|thunderstrike"] = { 3, 6, -26, 1432 },
			["Sonickan|thunderstrike"] = { 3, 6, -26, 1429 },
			["Stupidänimal|spineshatter"] = { 5, 3, -38, 14 },
			["Tìes|spineshatter"] = { 5, 3, -17, 15 },
			["Lôlgroundit|spineshatter"] = { 3, 3, 0, 45 },
			["Brubru|spineshatter"] = { 2, 2, -22, 147 },
			["Itsrng|spineshatter"] = { 0, 3, -32, 108 },
			["Mfkaxx|spineshatter"] = { 2, 0, 15, 1412 },
			["Schurkelade|spineshatter"] = { 1, 1, -19, 625 },
			["Ilovejade|spineshatter"] = { 1, 0, 4, 1370 },
			["Invinciblexx|spineshatter"] = { 1, 0, 4, 1305 },
			["Iogaila|spineshatter"] = { 1, 0, 13, 45 },
		},
	},
}

