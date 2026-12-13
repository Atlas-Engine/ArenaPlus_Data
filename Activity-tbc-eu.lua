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
	built = 1797123560,
	builtText = "2026-12-12 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Crymez|thunderstrike"] = { 3, 2, 34, 35 },
			["Darcula|thunderstrike"] = { 3, 2, 34, 32 },
			["Darkmid|spineshatter"] = { 1, 2, -21, 44 },
			["Qusy|spineshatter"] = { 1, 2, -25, 44 },
			["Izabelyrg|spineshatter"] = { 1, 1, -5, 9 },
			["Grimroll|thunderstrike"] = { 0, 1, -8, 47 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 12, 10, 24, 105 },
			["Crymez|thunderstrike"] = { 11, 10, 17, 35 },
			["Darcula|thunderstrike"] = { 11, 10, 17, 32 },
			["Darkmid|spineshatter"] = { 7, 8, -65, 44 },
			["Lôlgroundit|spineshatter"] = { 8, 7, -13, 167 },
			["Palabola|spineshatter"] = { 8, 7, 8, 105 },
			["Aespo|spineshatter"] = { 9, 2, -22, 179 },
			["Sunodaix|spineshatter"] = { 9, 2, 43, 179 },
			["Itsrng|spineshatter"] = { 6, 1, 58, 106 },
			["Qusy|spineshatter"] = { 3, 3, -36, 44 },
			["Skullords|spineshatter"] = { 2, 3, -13, 105 },
			["Crazymonkeyx|spineshatter"] = { 1, 2, -40, 105 },
			["Ilovejade|spineshatter"] = { 2, 1, -15, 86 },
			["Invinciblexx|spineshatter"] = { 2, 1, -15, 75 },
			["Izabelyrg|spineshatter"] = { 1, 1, -5, 9 },
			["Grimroll|thunderstrike"] = { 0, 1, -8, 47 },
			["Iggysmalls|spineshatter"] = { 0, 1, -17, 105 },
			["Riotx|spineshatter"] = { 0, 1, -17, 105 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 12, 10, 24, 105 },
			["Crymez|thunderstrike"] = { 11, 10, 17, 35 },
			["Darcula|thunderstrike"] = { 11, 10, 17, 32 },
			["Darkmid|spineshatter"] = { 7, 8, -65, 44 },
			["Lôlgroundit|spineshatter"] = { 8, 7, -13, 167 },
			["Palabola|spineshatter"] = { 8, 7, 8, 105 },
			["Skullords|spineshatter"] = { 3, 9, -54, 105 },
			["Aespo|spineshatter"] = { 9, 2, -22, 179 },
			["Sunodaix|spineshatter"] = { 9, 2, 43, 179 },
			["Névermore|spineshatter"] = { 6, 4, -21, 285 },
			["Hanmeimei|spineshatter"] = { 5, 2, 6, 334 },
			["Itsrng|spineshatter"] = { 6, 1, 58, 106 },
			["Mblol|spineshatter"] = { 7, 0, 26, 356 },
			["Trongodx|spineshatter"] = { 5, 2, 8, 333 },
			["Qusy|spineshatter"] = { 3, 3, -36, 44 },
			["Crazymonkeyx|spineshatter"] = { 1, 2, -40, 105 },
			["Ilovejade|spineshatter"] = { 2, 1, -15, 86 },
			["Invinciblexx|spineshatter"] = { 2, 1, -15, 75 },
			["Izabelyrg|spineshatter"] = { 1, 1, -5, 9 },
			["Warbunnyx|spineshatter"] = { 0, 2, -35, 352 },
			["Grimroll|thunderstrike"] = { 0, 1, -8, 47 },
			["Iggysmalls|spineshatter"] = { 0, 1, -17, 105 },
			["Riotx|spineshatter"] = { 0, 1, -17, 105 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 13, 12, -42, 105 },
			["Carrÿ|spineshatter"] = { 12, 10, 24, 105 },
			["Crymez|thunderstrike"] = { 11, 10, 17, 35 },
			["Darcula|thunderstrike"] = { 11, 10, 17, 32 },
			["Darkmid|spineshatter"] = { 7, 8, -65, 44 },
			["Lôlgroundit|spineshatter"] = { 8, 7, -13, 167 },
			["Palabola|spineshatter"] = { 8, 7, 8, 105 },
			["Aespo|spineshatter"] = { 9, 2, -22, 179 },
			["Sunodaix|spineshatter"] = { 9, 2, 43, 179 },
			["Névermore|spineshatter"] = { 6, 4, -21, 285 },
			["Mblol|spineshatter"] = { 8, 0, 32, 356 },
			["Vemma|spineshatter"] = { 8, 0, 80, 415 },
			["Hanmeimei|spineshatter"] = { 5, 2, 6, 334 },
			["Itsrng|spineshatter"] = { 6, 1, 58, 106 },
			["Trongodx|spineshatter"] = { 5, 2, 8, 333 },
			["Qusy|spineshatter"] = { 3, 3, -36, 44 },
			["Dapqueue|spineshatter"] = { 0, 5, -38, 430 },
			["Dominus|spineshatter"] = { 0, 5, -41, 428 },
			["Crazymonkeyx|spineshatter"] = { 1, 2, -40, 105 },
			["Ilovejade|spineshatter"] = { 2, 1, -15, 86 },
			["Invinciblexx|spineshatter"] = { 2, 1, -15, 75 },
			["Izabelyrg|spineshatter"] = { 1, 1, -5, 9 },
			["Warbunnyx|spineshatter"] = { 0, 2, -35, 352 },
			["Grimroll|thunderstrike"] = { 0, 1, -8, 47 },
			["Iggysmalls|spineshatter"] = { 0, 1, -17, 105 },
			["Riotx|spineshatter"] = { 0, 1, -17, 105 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 15, 15, -59, 105 },
			["Carrÿ|spineshatter"] = { 12, 10, 24, 105 },
			["Crymez|thunderstrike"] = { 11, 10, 17, 35 },
			["Darcula|thunderstrike"] = { 11, 10, 17, 32 },
			["Darkmid|spineshatter"] = { 7, 8, -65, 44 },
			["Lôlgroundit|spineshatter"] = { 8, 7, -13, 167 },
			["Palabola|spineshatter"] = { 8, 7, 8, 105 },
			["Пиноккио|anniversary"] = { 9, 5, -1, 1425 },
			["Сократ|anniversary"] = { 9, 5, -1, 1398 },
			["Aespo|spineshatter"] = { 9, 2, -22, 179 },
			["Sunodaix|spineshatter"] = { 9, 2, 43, 179 },
			["Névermore|spineshatter"] = { 6, 4, -21, 285 },
			["Mblol|spineshatter"] = { 8, 0, 32, 356 },
			["Vemma|spineshatter"] = { 8, 0, 80, 415 },
			["Hanmeimei|spineshatter"] = { 5, 2, 6, 334 },
			["Itsrng|spineshatter"] = { 6, 1, 58, 106 },
			["Trongodx|spineshatter"] = { 5, 2, 8, 333 },
			["Qusy|spineshatter"] = { 3, 3, -36, 44 },
			["Dapqueue|spineshatter"] = { 0, 5, -38, 430 },
			["Dominus|spineshatter"] = { 0, 5, -41, 428 },
			["Crazymonkeyx|spineshatter"] = { 1, 2, -40, 105 },
			["Ilovejade|spineshatter"] = { 2, 1, -15, 86 },
			["Invinciblexx|spineshatter"] = { 2, 1, -15, 75 },
			["Izabelyrg|spineshatter"] = { 1, 1, -5, 9 },
			["Warbunnyx|spineshatter"] = { 0, 2, -35, 352 },
			["Grimroll|thunderstrike"] = { 0, 1, -8, 47 },
			["Iggysmalls|spineshatter"] = { 0, 1, -17, 105 },
			["Riotx|spineshatter"] = { 0, 1, -17, 105 },
		},
	},
}

