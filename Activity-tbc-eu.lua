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
	built = 1797141569,
	builtText = "2026-12-13 12:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Vemma|spineshatter"] = { 0, 1, -7, 115 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Vemma|spineshatter"] = { 9, 10, 19, 115 },
			["Mblol|spineshatter"] = { 8, 9, -71, 220 },
			["Orcabrina|spineshatter"] = { 3, 9, -22, 259 },
			["Sustanøn|spineshatter"] = { 3, 9, -22, 262 },
			["Iggysmalls|spineshatter"] = { 8, 1, 29, 199 },
			["Riotx|spineshatter"] = { 8, 1, 23, 210 },
			["Crazymonkeyx|spineshatter"] = { 5, 1, 21, 303 },
			["Shadowteenx|spineshatter"] = { 5, 1, 19, 225 },
			["Crymez|thunderstrike"] = { 3, 2, 34, 336 },
			["Darcula|thunderstrike"] = { 3, 2, 34, 332 },
			["Qusy|spineshatter"] = { 1, 3, -38, 269 },
			["Darkmid|spineshatter"] = { 1, 2, -21, 344 },
			["Izabelyrg|spineshatter"] = { 1, 1, -5, 309 },
			["Grimroll|thunderstrike"] = { 0, 1, -8, 347 },
			["Krombopulos|spineshatter"] = { 0, 1, -13, 270 },
			["Proxvostix|spineshatter"] = { 0, 1, -17, 225 },
			["Tenacîty|spineshatter"] = { 0, 1, -18, 225 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Vemma|spineshatter"] = { 16, 10, 85, 115 },
			["Mblol|spineshatter"] = { 15, 9, -45, 220 },
			["Carrÿ|spineshatter"] = { 12, 10, 24, 405 },
			["Crymez|thunderstrike"] = { 11, 10, 17, 336 },
			["Darcula|thunderstrike"] = { 11, 10, 17, 332 },
			["Darkmid|spineshatter"] = { 7, 8, -65, 344 },
			["Lôlgroundit|spineshatter"] = { 8, 7, -13, 467 },
			["Palabola|spineshatter"] = { 8, 7, 8, 405 },
			["Orcabrina|spineshatter"] = { 3, 9, -22, 259 },
			["Skullords|spineshatter"] = { 3, 9, -54, 405 },
			["Sustanøn|spineshatter"] = { 3, 9, -22, 262 },
			["Aespo|spineshatter"] = { 9, 2, -22, 479 },
			["Sunodaix|spineshatter"] = { 9, 2, 43, 479 },
			["Iggysmalls|spineshatter"] = { 8, 2, 12, 199 },
			["Névermore|spineshatter"] = { 6, 4, -21, 585 },
			["Riotx|spineshatter"] = { 8, 2, 6, 210 },
			["Crazymonkeyx|spineshatter"] = { 6, 3, -19, 303 },
			["Hanmeimei|spineshatter"] = { 5, 2, 6, 635 },
			["Itsrng|spineshatter"] = { 6, 1, 58, 406 },
			["Qusy|spineshatter"] = { 3, 4, -49, 269 },
			["Trongodx|spineshatter"] = { 5, 2, 8, 634 },
			["Shadowteenx|spineshatter"] = { 5, 1, 19, 225 },
			["Ilovejade|spineshatter"] = { 2, 1, -15, 386 },
			["Invinciblexx|spineshatter"] = { 2, 1, -15, 375 },
			["Izabelyrg|spineshatter"] = { 1, 1, -5, 309 },
			["Warbunnyx|spineshatter"] = { 0, 2, -35, 652 },
			["Grimroll|thunderstrike"] = { 0, 1, -8, 347 },
			["Krombopulos|spineshatter"] = { 0, 1, -13, 270 },
			["Proxvostix|spineshatter"] = { 0, 1, -17, 225 },
			["Tenacîty|spineshatter"] = { 0, 1, -18, 225 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Vemma|spineshatter"] = { 17, 10, 99, 115 },
			["Mblol|spineshatter"] = { 16, 9, -39, 220 },
			["Skullords|spineshatter"] = { 13, 12, -42, 405 },
			["Carrÿ|spineshatter"] = { 12, 10, 24, 405 },
			["Crymez|thunderstrike"] = { 11, 10, 17, 336 },
			["Darcula|thunderstrike"] = { 11, 10, 17, 332 },
			["Darkmid|spineshatter"] = { 7, 8, -65, 344 },
			["Lôlgroundit|spineshatter"] = { 8, 7, -13, 467 },
			["Palabola|spineshatter"] = { 8, 7, 8, 405 },
			["Orcabrina|spineshatter"] = { 3, 9, -22, 259 },
			["Sustanøn|spineshatter"] = { 3, 9, -22, 262 },
			["Aespo|spineshatter"] = { 9, 2, -22, 479 },
			["Sunodaix|spineshatter"] = { 9, 2, 43, 479 },
			["Iggysmalls|spineshatter"] = { 8, 2, 12, 199 },
			["Névermore|spineshatter"] = { 6, 4, -21, 585 },
			["Riotx|spineshatter"] = { 8, 2, 6, 210 },
			["Crazymonkeyx|spineshatter"] = { 6, 3, -19, 303 },
			["Hanmeimei|spineshatter"] = { 5, 2, 6, 635 },
			["Itsrng|spineshatter"] = { 6, 1, 58, 406 },
			["Qusy|spineshatter"] = { 3, 4, -49, 269 },
			["Trongodx|spineshatter"] = { 5, 2, 8, 634 },
			["Shadowteenx|spineshatter"] = { 5, 1, 19, 225 },
			["Dapqueue|spineshatter"] = { 0, 5, -38, 731 },
			["Dominus|spineshatter"] = { 0, 5, -41, 728 },
			["Ilovejade|spineshatter"] = { 2, 1, -15, 386 },
			["Invinciblexx|spineshatter"] = { 2, 1, -15, 375 },
			["Izabelyrg|spineshatter"] = { 1, 1, -5, 309 },
			["Warbunnyx|spineshatter"] = { 0, 2, -35, 652 },
			["Grimroll|thunderstrike"] = { 0, 1, -8, 347 },
			["Krombopulos|spineshatter"] = { 0, 1, -13, 270 },
			["Proxvostix|spineshatter"] = { 0, 1, -17, 225 },
			["Tenacîty|spineshatter"] = { 0, 1, -18, 225 },
		},
	},
}

