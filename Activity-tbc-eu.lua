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
	built = 1797119960,
	builtText = "2026-12-12 06:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 12, 10, 24, 45 },
			["Crymez|thunderstrike"] = { 8, 8, -17, 45 },
			["Darcula|thunderstrike"] = { 8, 8, -17, 45 },
			["Palabola|spineshatter"] = { 8, 7, 8, 45 },
			["Itsrng|spineshatter"] = { 6, 1, 58, 46 },
			["Skullords|spineshatter"] = { 2, 3, -13, 45 },
			["Crazymonkeyx|spineshatter"] = { 1, 2, -40, 45 },
			["Ilovejade|spineshatter"] = { 2, 1, -15, 26 },
			["Invinciblexx|spineshatter"] = { 2, 1, -15, 15 },
			["Qusy|spineshatter"] = { 2, 1, -11, 45 },
			["Iggysmalls|spineshatter"] = { 0, 1, -17, 45 },
			["Riotx|spineshatter"] = { 0, 1, -17, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 12, 10, 24, 45 },
			["Crymez|thunderstrike"] = { 8, 8, -17, 45 },
			["Darcula|thunderstrike"] = { 8, 8, -17, 45 },
			["Lôlgroundit|spineshatter"] = { 8, 7, -13, 107 },
			["Palabola|spineshatter"] = { 8, 7, 8, 45 },
			["Darkmid|spineshatter"] = { 6, 6, -44, 95 },
			["Skullords|spineshatter"] = { 3, 9, -54, 45 },
			["Aespo|spineshatter"] = { 9, 2, -22, 119 },
			["Sunodaix|spineshatter"] = { 9, 2, 43, 119 },
			["Itsrng|spineshatter"] = { 6, 1, 58, 46 },
			["Crazymonkeyx|spineshatter"] = { 1, 2, -40, 45 },
			["Ilovejade|spineshatter"] = { 2, 1, -15, 26 },
			["Invinciblexx|spineshatter"] = { 2, 1, -15, 15 },
			["Qusy|spineshatter"] = { 2, 1, -11, 45 },
			["Iggysmalls|spineshatter"] = { 0, 1, -17, 45 },
			["Riotx|spineshatter"] = { 0, 1, -17, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 12, 10, 24, 45 },
			["Crymez|thunderstrike"] = { 8, 8, -17, 45 },
			["Darcula|thunderstrike"] = { 8, 8, -17, 45 },
			["Lôlgroundit|spineshatter"] = { 8, 7, -13, 107 },
			["Palabola|spineshatter"] = { 8, 7, 8, 45 },
			["Darkmid|spineshatter"] = { 6, 6, -44, 95 },
			["Skullords|spineshatter"] = { 3, 9, -54, 45 },
			["Aespo|spineshatter"] = { 9, 2, -22, 119 },
			["Sunodaix|spineshatter"] = { 9, 2, 43, 119 },
			["Névermore|spineshatter"] = { 6, 4, -21, 225 },
			["Hanmeimei|spineshatter"] = { 5, 2, 6, 274 },
			["Itsrng|spineshatter"] = { 6, 1, 58, 46 },
			["Mblol|spineshatter"] = { 7, 0, 26, 296 },
			["Trongodx|spineshatter"] = { 5, 2, 8, 273 },
			["Vemma|spineshatter"] = { 7, 0, 66, 355 },
			["Crazymonkeyx|spineshatter"] = { 1, 2, -40, 45 },
			["Ilovejade|spineshatter"] = { 2, 1, -15, 26 },
			["Invinciblexx|spineshatter"] = { 2, 1, -15, 15 },
			["Qusy|spineshatter"] = { 2, 1, -11, 45 },
			["Warbunnyx|spineshatter"] = { 0, 2, -35, 292 },
			["Iggysmalls|spineshatter"] = { 0, 1, -17, 45 },
			["Riotx|spineshatter"] = { 0, 1, -17, 45 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 13, 12, -42, 45 },
			["Carrÿ|spineshatter"] = { 12, 10, 24, 45 },
			["Crymez|thunderstrike"] = { 8, 8, -17, 45 },
			["Darcula|thunderstrike"] = { 8, 8, -17, 45 },
			["Lôlgroundit|spineshatter"] = { 8, 7, -13, 107 },
			["Palabola|spineshatter"] = { 8, 7, 8, 45 },
			["Darkmid|spineshatter"] = { 6, 6, -44, 95 },
			["Aespo|spineshatter"] = { 9, 2, -22, 119 },
			["Sunodaix|spineshatter"] = { 9, 2, 43, 119 },
			["Névermore|spineshatter"] = { 6, 4, -21, 225 },
			["Mblol|spineshatter"] = { 8, 0, 32, 296 },
			["Vemma|spineshatter"] = { 8, 0, 80, 355 },
			["Hanmeimei|spineshatter"] = { 5, 2, 6, 274 },
			["Itsrng|spineshatter"] = { 6, 1, 58, 46 },
			["Trongodx|spineshatter"] = { 5, 2, 8, 273 },
			["Dapqueue|spineshatter"] = { 0, 5, -38, 370 },
			["Dominus|spineshatter"] = { 0, 5, -41, 368 },
			["Crazymonkeyx|spineshatter"] = { 1, 2, -40, 45 },
			["Ilovejade|spineshatter"] = { 2, 1, -15, 26 },
			["Invinciblexx|spineshatter"] = { 2, 1, -15, 15 },
			["Qusy|spineshatter"] = { 2, 1, -11, 45 },
			["Warbunnyx|spineshatter"] = { 0, 2, -35, 292 },
			["Iggysmalls|spineshatter"] = { 0, 1, -17, 45 },
			["Riotx|spineshatter"] = { 0, 1, -17, 45 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 15, 15, -59, 45 },
			["Carrÿ|spineshatter"] = { 12, 10, 24, 45 },
			["Crymez|thunderstrike"] = { 8, 8, -17, 45 },
			["Darcula|thunderstrike"] = { 8, 8, -17, 45 },
			["Lôlgroundit|spineshatter"] = { 8, 7, -13, 107 },
			["Palabola|spineshatter"] = { 8, 7, 8, 45 },
			["Orcabrina|spineshatter"] = { 5, 9, -24, 1401 },
			["Sustanøn|spineshatter"] = { 5, 9, -24, 1402 },
			["Пиноккио|anniversary"] = { 9, 5, -1, 1365 },
			["Сократ|anniversary"] = { 9, 5, -1, 1338 },
			["Darkmid|spineshatter"] = { 6, 6, -44, 95 },
			["Aespo|spineshatter"] = { 9, 2, -22, 119 },
			["Sunodaix|spineshatter"] = { 9, 2, 43, 119 },
			["Névermore|spineshatter"] = { 6, 4, -21, 225 },
			["Clivv|spineshatter"] = { 6, 3, 53, 1389 },
			["Daisyqt|spineshatter"] = { 6, 3, 53, 1383 },
			["Mblol|spineshatter"] = { 8, 0, 32, 296 },
			["Meramoon|spineshatter"] = { 7, 1, 26, 1415 },
			["Tomatohead|spineshatter"] = { 7, 1, 17, 1424 },
			["Vemma|spineshatter"] = { 8, 0, 80, 355 },
			["Hanmeimei|spineshatter"] = { 5, 2, 6, 274 },
			["Itsrng|spineshatter"] = { 6, 1, 58, 46 },
			["Trongodx|spineshatter"] = { 5, 2, 8, 273 },
			["Dapqueue|spineshatter"] = { 0, 5, -38, 370 },
			["Dominus|spineshatter"] = { 0, 5, -41, 368 },
			["Crazymonkeyx|spineshatter"] = { 1, 2, -40, 45 },
			["Ilovejade|spineshatter"] = { 2, 1, -15, 26 },
			["Invinciblexx|spineshatter"] = { 2, 1, -15, 15 },
			["Qusy|spineshatter"] = { 2, 1, -11, 45 },
			["Warbunnyx|spineshatter"] = { 0, 2, -35, 292 },
			["Iggysmalls|spineshatter"] = { 0, 1, -17, 45 },
			["Riotx|spineshatter"] = { 0, 1, -17, 45 },
		},
	},
}

