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
	built = 1797152363,
	builtText = "2026-12-13 03:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Vemma|spineshatter"] = { 0, 1, -7, 295 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 12, 10, 24, 585 },
			["Crymez|thunderstrike"] = { 11, 10, 17, 515 },
			["Darcula|thunderstrike"] = { 11, 10, 17, 512 },
			["Vemma|spineshatter"] = { 9, 10, 19, 295 },
			["Mblol|spineshatter"] = { 8, 9, -71, 400 },
			["Darkmid|spineshatter"] = { 7, 8, -65, 524 },
			["Lôlgroundit|spineshatter"] = { 8, 7, -13, 647 },
			["Palabola|spineshatter"] = { 8, 7, 8, 585 },
			["Orcabrina|spineshatter"] = { 3, 9, -22, 439 },
			["Skullords|spineshatter"] = { 3, 9, -54, 585 },
			["Sustanøn|spineshatter"] = { 3, 9, -22, 442 },
			["Aespo|spineshatter"] = { 9, 2, -22, 659 },
			["Sunodaix|spineshatter"] = { 9, 2, 43, 659 },
			["Iggysmalls|spineshatter"] = { 8, 2, 12, 379 },
			["Riotx|spineshatter"] = { 8, 2, 6, 390 },
			["Crazymonkeyx|spineshatter"] = { 6, 3, -19, 483 },
			["Itsrng|spineshatter"] = { 6, 1, 58, 586 },
			["Qusy|spineshatter"] = { 3, 4, -49, 449 },
			["Shadowteenx|spineshatter"] = { 5, 1, 19, 405 },
			["Ilovejade|spineshatter"] = { 2, 1, -15, 566 },
			["Invinciblexx|spineshatter"] = { 2, 1, -15, 555 },
			["Izabelyrg|spineshatter"] = { 1, 1, -5, 489 },
			["Grimroll|thunderstrike"] = { 0, 1, -8, 527 },
			["Krombopulos|spineshatter"] = { 0, 1, -13, 450 },
			["Proxvostix|spineshatter"] = { 0, 1, -17, 405 },
			["Tenacîty|spineshatter"] = { 0, 1, -18, 405 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Vemma|spineshatter"] = { 17, 10, 99, 295 },
			["Mblol|spineshatter"] = { 16, 9, -39, 400 },
			["Skullords|spineshatter"] = { 13, 12, -42, 585 },
			["Carrÿ|spineshatter"] = { 12, 10, 24, 585 },
			["Crymez|thunderstrike"] = { 11, 10, 17, 515 },
			["Darcula|thunderstrike"] = { 11, 10, 17, 512 },
			["Darkmid|spineshatter"] = { 7, 8, -65, 524 },
			["Lôlgroundit|spineshatter"] = { 8, 7, -13, 647 },
			["Palabola|spineshatter"] = { 8, 7, 8, 585 },
			["Orcabrina|spineshatter"] = { 3, 9, -22, 439 },
			["Sustanøn|spineshatter"] = { 3, 9, -22, 442 },
			["Aespo|spineshatter"] = { 9, 2, -22, 659 },
			["Sunodaix|spineshatter"] = { 9, 2, 43, 659 },
			["Iggysmalls|spineshatter"] = { 8, 2, 12, 379 },
			["Névermore|spineshatter"] = { 6, 4, -21, 765 },
			["Riotx|spineshatter"] = { 8, 2, 6, 390 },
			["Crazymonkeyx|spineshatter"] = { 6, 3, -19, 483 },
			["Hanmeimei|spineshatter"] = { 5, 2, 6, 814 },
			["Itsrng|spineshatter"] = { 6, 1, 58, 586 },
			["Qusy|spineshatter"] = { 3, 4, -49, 449 },
			["Trongodx|spineshatter"] = { 5, 2, 8, 814 },
			["Shadowteenx|spineshatter"] = { 5, 1, 19, 405 },
			["Dapqueue|spineshatter"] = { 0, 5, -38, 910 },
			["Dominus|spineshatter"] = { 0, 5, -41, 908 },
			["Ilovejade|spineshatter"] = { 2, 1, -15, 566 },
			["Invinciblexx|spineshatter"] = { 2, 1, -15, 555 },
			["Izabelyrg|spineshatter"] = { 1, 1, -5, 489 },
			["Warbunnyx|spineshatter"] = { 0, 2, -35, 832 },
			["Grimroll|thunderstrike"] = { 0, 1, -8, 527 },
			["Krombopulos|spineshatter"] = { 0, 1, -13, 450 },
			["Proxvostix|spineshatter"] = { 0, 1, -17, 405 },
			["Tenacîty|spineshatter"] = { 0, 1, -18, 405 },
		},
	},
}

