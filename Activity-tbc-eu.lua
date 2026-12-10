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
	built = 1796939958,
	builtText = "2026-12-10 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Iogaila|spineshatter"] = { 7, 9, 9, 20 },
			["Izabelyrg|spineshatter"] = { 7, 9, -54, 20 },
			["Skullords|spineshatter"] = { 10, 1, 134, 15 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Hanmeimei|spineshatter"] = { 13, 10, -33, 105 },
			["Trongodx|spineshatter"] = { 13, 10, -25, 123 },
			["Iogaila|spineshatter"] = { 8, 9, 22, 20 },
			["Izabelyrg|spineshatter"] = { 8, 9, -46, 20 },
			["Carrÿ|spineshatter"] = { 12, 3, 85, 105 },
			["Skullords|spineshatter"] = { 10, 1, 134, 15 },
			["Bezikki|spineshatter"] = { 3, 7, -44, 64 },
			["Uweboll|spineshatter"] = { 3, 7, -41, 65 },
			["Delivers|spineshatter"] = { 3, 6, -35, 128 },
			["Druidcoachx|spineshatter"] = { 3, 6, -52, 105 },
			["Stupidänimal|spineshatter"] = { 5, 3, -38, 74 },
			["Tìes|spineshatter"] = { 5, 3, -17, 75 },
			["Lôlgroundit|spineshatter"] = { 3, 3, 0, 105 },
			["Nutcracky|spineshatter"] = { 4, 1, 41, 105 },
			["Itsrng|spineshatter"] = { 0, 3, -32, 168 },
			["Kugellblitz|spineshatter"] = { 1, 0, 15, 105 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Hanmeimei|spineshatter"] = { 13, 10, -33, 105 },
			["Trongodx|spineshatter"] = { 13, 10, -25, 123 },
			["Iogaila|spineshatter"] = { 8, 9, 22, 20 },
			["Izabelyrg|spineshatter"] = { 8, 9, -46, 20 },
			["Carrÿ|spineshatter"] = { 12, 3, 85, 105 },
			["Skullords|spineshatter"] = { 10, 1, 134, 15 },
			["Bezikki|spineshatter"] = { 3, 7, -44, 64 },
			["Kugellblitz|spineshatter"] = { 8, 2, 64, 105 },
			["Uweboll|spineshatter"] = { 3, 7, -41, 65 },
			["Delivers|spineshatter"] = { 3, 6, -35, 128 },
			["Druidcoachx|spineshatter"] = { 3, 6, -52, 105 },
			["Stupidänimal|spineshatter"] = { 5, 3, -38, 74 },
			["Tìes|spineshatter"] = { 5, 3, -17, 75 },
			["Lôlgroundit|spineshatter"] = { 3, 3, 0, 105 },
			["Nutcracky|spineshatter"] = { 4, 1, 41, 105 },
			["Brubru|spineshatter"] = { 2, 2, -22, 207 },
			["Itsrng|spineshatter"] = { 0, 3, -32, 168 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Hanmeimei|spineshatter"] = { 13, 10, -33, 105 },
			["Trongodx|spineshatter"] = { 13, 10, -25, 123 },
			["Iogaila|spineshatter"] = { 8, 9, 22, 20 },
			["Izabelyrg|spineshatter"] = { 8, 9, -46, 20 },
			["Carrÿ|spineshatter"] = { 12, 3, 85, 105 },
			["Skullords|spineshatter"] = { 10, 1, 134, 15 },
			["Bezikki|spineshatter"] = { 3, 7, -44, 64 },
			["Kugellblitz|spineshatter"] = { 8, 2, 64, 105 },
			["Uweboll|spineshatter"] = { 3, 7, -41, 65 },
			["Delivers|spineshatter"] = { 3, 6, -35, 128 },
			["Druidcoachx|spineshatter"] = { 3, 6, -52, 105 },
			["Stupidänimal|spineshatter"] = { 5, 3, -38, 74 },
			["Tìes|spineshatter"] = { 5, 3, -17, 75 },
			["Lôlgroundit|spineshatter"] = { 3, 3, 0, 105 },
			["Nutcracky|spineshatter"] = { 4, 1, 41, 105 },
			["Brubru|spineshatter"] = { 2, 2, -22, 207 },
			["Itsrng|spineshatter"] = { 0, 3, -32, 168 },
			["Schurkelade|spineshatter"] = { 1, 1, -19, 685 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 27, 14, 86, 105 },
			["Kugellblitz|spineshatter"] = { 23, 13, 73, 105 },
			["Skullords|spineshatter"] = { 16, 12, 141, 15 },
			["Hanmeimei|spineshatter"] = { 13, 10, -33, 105 },
			["Trongodx|spineshatter"] = { 13, 10, -25, 123 },
			["Orcabrina|spineshatter"] = { 7, 12, -50, 1344 },
			["Sustanøn|spineshatter"] = { 7, 12, -50, 1344 },
			["Iogaila|spineshatter"] = { 8, 9, 22, 20 },
			["Izabelyrg|spineshatter"] = { 8, 9, -46, 20 },
			["Hurtie|spineshatter"] = { 10, 5, 32, 1365 },
			["Zanven|spineshatter"] = { 10, 5, 32, 1365 },
			["Bezikki|spineshatter"] = { 3, 7, -44, 64 },
			["Uweboll|spineshatter"] = { 3, 7, -41, 65 },
			["Delivers|spineshatter"] = { 3, 6, -35, 128 },
			["Druidcoachx|spineshatter"] = { 3, 6, -52, 105 },
			["Stupidänimal|spineshatter"] = { 5, 3, -38, 74 },
			["Tìes|spineshatter"] = { 5, 3, -17, 75 },
			["Lôlgroundit|spineshatter"] = { 3, 3, 0, 105 },
			["Nutcracky|spineshatter"] = { 4, 1, 41, 105 },
			["Brubru|spineshatter"] = { 2, 2, -22, 207 },
			["Itsrng|spineshatter"] = { 0, 3, -32, 168 },
			["Schurkelade|spineshatter"] = { 1, 1, -19, 685 },
			["Ilovejade|spineshatter"] = { 1, 0, 4, 1430 },
			["Invinciblexx|spineshatter"] = { 1, 0, 4, 1365 },
		},
	},
}

