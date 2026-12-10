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
	built = 1796943561,
	builtText = "2026-12-10 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Lôlgroundit|spineshatter"] = { 14, 11, 53, 24 },
			["Sonickan|thunderstrike"] = { 3, 5, -12, 23 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 33 },
			["Nutcracky|spineshatter"] = { 4, 0, 47, 49 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Lôlgroundit|spineshatter"] = { 17, 14, 53, 24 },
			["Hanmeimei|spineshatter"] = { 13, 10, -33, 165 },
			["Iogaila|spineshatter"] = { 8, 9, 22, 80 },
			["Izabelyrg|spineshatter"] = { 8, 9, -46, 80 },
			["Druidcoachxx|spineshatter"] = { 10, 1, 49, 71 },
			["Skullords|spineshatter"] = { 10, 1, 134, 75 },
			["Bezikki|spineshatter"] = { 3, 7, -44, 124 },
			["Uweboll|spineshatter"] = { 3, 7, -41, 125 },
			["Druidcoachx|spineshatter"] = { 3, 6, -52, 165 },
			["Nutcracky|spineshatter"] = { 8, 1, 88, 49 },
			["Sonickan|thunderstrike"] = { 3, 5, -12, 23 },
			["Stupidänimal|spineshatter"] = { 5, 3, -38, 134 },
			["Tìes|spineshatter"] = { 5, 3, -17, 135 },
			["Carrÿ|spineshatter"] = { 5, 1, 37, 165 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 33 },
			["Kugellblitz|spineshatter"] = { 1, 0, 15, 165 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Lôlgroundit|spineshatter"] = { 17, 14, 53, 24 },
			["Hanmeimei|spineshatter"] = { 13, 10, -33, 165 },
			["Trongodx|spineshatter"] = { 13, 10, -25, 183 },
			["Iogaila|spineshatter"] = { 8, 9, 22, 80 },
			["Izabelyrg|spineshatter"] = { 8, 9, -46, 80 },
			["Carrÿ|spineshatter"] = { 12, 3, 85, 165 },
			["Druidcoachxx|spineshatter"] = { 10, 1, 49, 71 },
			["Skullords|spineshatter"] = { 10, 1, 134, 75 },
			["Bezikki|spineshatter"] = { 3, 7, -44, 124 },
			["Kugellblitz|spineshatter"] = { 8, 2, 64, 165 },
			["Uweboll|spineshatter"] = { 3, 7, -41, 125 },
			["Delivers|spineshatter"] = { 3, 6, -35, 188 },
			["Druidcoachx|spineshatter"] = { 3, 6, -52, 165 },
			["Nutcracky|spineshatter"] = { 8, 1, 88, 49 },
			["Sonickan|thunderstrike"] = { 3, 5, -12, 23 },
			["Stupidänimal|spineshatter"] = { 5, 3, -38, 134 },
			["Tìes|spineshatter"] = { 5, 3, -17, 135 },
			["Brubru|spineshatter"] = { 2, 2, -22, 267 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 33 },
			["Itsrng|spineshatter"] = { 0, 3, -32, 228 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lôlgroundit|spineshatter"] = { 17, 14, 53, 24 },
			["Hanmeimei|spineshatter"] = { 13, 10, -33, 165 },
			["Trongodx|spineshatter"] = { 13, 10, -25, 183 },
			["Iogaila|spineshatter"] = { 8, 9, 22, 80 },
			["Izabelyrg|spineshatter"] = { 8, 9, -46, 80 },
			["Carrÿ|spineshatter"] = { 12, 3, 85, 165 },
			["Druidcoachxx|spineshatter"] = { 10, 1, 49, 71 },
			["Skullords|spineshatter"] = { 10, 1, 134, 75 },
			["Bezikki|spineshatter"] = { 3, 7, -44, 124 },
			["Kugellblitz|spineshatter"] = { 8, 2, 64, 165 },
			["Uweboll|spineshatter"] = { 3, 7, -41, 125 },
			["Delivers|spineshatter"] = { 3, 6, -35, 188 },
			["Druidcoachx|spineshatter"] = { 3, 6, -52, 165 },
			["Nutcracky|spineshatter"] = { 8, 1, 88, 49 },
			["Sonickan|thunderstrike"] = { 3, 5, -12, 23 },
			["Stupidänimal|spineshatter"] = { 5, 3, -38, 134 },
			["Tìes|spineshatter"] = { 5, 3, -17, 135 },
			["Brubru|spineshatter"] = { 2, 2, -22, 267 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 33 },
			["Itsrng|spineshatter"] = { 0, 3, -32, 228 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 27, 14, 86, 165 },
			["Kugellblitz|spineshatter"] = { 23, 13, 73, 165 },
			["Lôlgroundit|spineshatter"] = { 17, 14, 53, 24 },
			["Hanmeimei|spineshatter"] = { 13, 10, -33, 165 },
			["Trongodx|spineshatter"] = { 13, 10, -25, 183 },
			["Orcabrina|spineshatter"] = { 7, 12, -50, 1404 },
			["Sustanøn|spineshatter"] = { 7, 12, -50, 1404 },
			["Iogaila|spineshatter"] = { 8, 9, 22, 80 },
			["Izabelyrg|spineshatter"] = { 8, 9, -46, 80 },
			["Hurtie|spineshatter"] = { 10, 5, 32, 1425 },
			["Zanven|spineshatter"] = { 10, 5, 32, 1425 },
			["Druidcoachxx|spineshatter"] = { 10, 1, 49, 71 },
			["Skullords|spineshatter"] = { 10, 1, 134, 75 },
			["Bezikki|spineshatter"] = { 3, 7, -44, 124 },
			["Uweboll|spineshatter"] = { 3, 7, -41, 125 },
			["Delivers|spineshatter"] = { 3, 6, -35, 188 },
			["Druidcoachx|spineshatter"] = { 3, 6, -52, 165 },
			["Nutcracky|spineshatter"] = { 8, 1, 88, 49 },
			["Sonickan|thunderstrike"] = { 3, 5, -12, 23 },
			["Stupidänimal|spineshatter"] = { 5, 3, -38, 134 },
			["Tìes|spineshatter"] = { 5, 3, -17, 135 },
			["Brubru|spineshatter"] = { 2, 2, -22, 267 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 33 },
			["Itsrng|spineshatter"] = { 0, 3, -32, 228 },
			["Schurkelade|spineshatter"] = { 1, 1, -19, 745 },
			["Invinciblexx|spineshatter"] = { 1, 0, 4, 1425 },
		},
	},
}

