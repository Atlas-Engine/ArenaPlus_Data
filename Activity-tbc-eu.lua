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
	built = 1797148763,
	builtText = "2026-12-13 02:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Vemma|spineshatter"] = { 9, 10, 19, 235 },
			["Mblol|spineshatter"] = { 8, 9, -71, 340 },
			["Iggysmalls|spineshatter"] = { 8, 1, 29, 319 },
			["Riotx|spineshatter"] = { 8, 1, 23, 330 },
			["Shadowteenx|spineshatter"] = { 5, 1, 19, 345 },
			["Proxvostix|spineshatter"] = { 0, 1, -17, 345 },
			["Tenacîty|spineshatter"] = { 0, 1, -18, 345 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 12, 10, 24, 525 },
			["Crymez|thunderstrike"] = { 11, 10, 17, 455 },
			["Darcula|thunderstrike"] = { 11, 10, 17, 452 },
			["Vemma|spineshatter"] = { 9, 10, 19, 235 },
			["Mblol|spineshatter"] = { 8, 9, -71, 340 },
			["Darkmid|spineshatter"] = { 7, 8, -65, 464 },
			["Lôlgroundit|spineshatter"] = { 8, 7, -13, 587 },
			["Palabola|spineshatter"] = { 8, 7, 8, 525 },
			["Orcabrina|spineshatter"] = { 3, 9, -22, 379 },
			["Skullords|spineshatter"] = { 3, 9, -54, 525 },
			["Sustanøn|spineshatter"] = { 3, 9, -22, 382 },
			["Aespo|spineshatter"] = { 9, 2, -22, 599 },
			["Sunodaix|spineshatter"] = { 9, 2, 43, 599 },
			["Iggysmalls|spineshatter"] = { 8, 2, 12, 319 },
			["Névermore|spineshatter"] = { 6, 4, -21, 705 },
			["Riotx|spineshatter"] = { 8, 2, 6, 330 },
			["Crazymonkeyx|spineshatter"] = { 6, 3, -19, 423 },
			["Itsrng|spineshatter"] = { 6, 1, 58, 526 },
			["Qusy|spineshatter"] = { 3, 4, -49, 389 },
			["Shadowteenx|spineshatter"] = { 5, 1, 19, 345 },
			["Ilovejade|spineshatter"] = { 2, 1, -15, 506 },
			["Invinciblexx|spineshatter"] = { 2, 1, -15, 495 },
			["Izabelyrg|spineshatter"] = { 1, 1, -5, 429 },
			["Grimroll|thunderstrike"] = { 0, 1, -8, 467 },
			["Krombopulos|spineshatter"] = { 0, 1, -13, 390 },
			["Proxvostix|spineshatter"] = { 0, 1, -17, 345 },
			["Tenacîty|spineshatter"] = { 0, 1, -18, 345 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Vemma|spineshatter"] = { 17, 10, 99, 235 },
			["Mblol|spineshatter"] = { 16, 9, -39, 340 },
			["Skullords|spineshatter"] = { 13, 12, -42, 525 },
			["Carrÿ|spineshatter"] = { 12, 10, 24, 525 },
			["Crymez|thunderstrike"] = { 11, 10, 17, 455 },
			["Darcula|thunderstrike"] = { 11, 10, 17, 452 },
			["Darkmid|spineshatter"] = { 7, 8, -65, 464 },
			["Lôlgroundit|spineshatter"] = { 8, 7, -13, 587 },
			["Palabola|spineshatter"] = { 8, 7, 8, 525 },
			["Orcabrina|spineshatter"] = { 3, 9, -22, 379 },
			["Sustanøn|spineshatter"] = { 3, 9, -22, 382 },
			["Aespo|spineshatter"] = { 9, 2, -22, 599 },
			["Sunodaix|spineshatter"] = { 9, 2, 43, 599 },
			["Iggysmalls|spineshatter"] = { 8, 2, 12, 319 },
			["Névermore|spineshatter"] = { 6, 4, -21, 705 },
			["Riotx|spineshatter"] = { 8, 2, 6, 330 },
			["Crazymonkeyx|spineshatter"] = { 6, 3, -19, 423 },
			["Hanmeimei|spineshatter"] = { 5, 2, 6, 754 },
			["Itsrng|spineshatter"] = { 6, 1, 58, 526 },
			["Qusy|spineshatter"] = { 3, 4, -49, 389 },
			["Trongodx|spineshatter"] = { 5, 2, 8, 754 },
			["Shadowteenx|spineshatter"] = { 5, 1, 19, 345 },
			["Dapqueue|spineshatter"] = { 0, 5, -38, 850 },
			["Dominus|spineshatter"] = { 0, 5, -41, 848 },
			["Ilovejade|spineshatter"] = { 2, 1, -15, 506 },
			["Invinciblexx|spineshatter"] = { 2, 1, -15, 495 },
			["Izabelyrg|spineshatter"] = { 1, 1, -5, 429 },
			["Warbunnyx|spineshatter"] = { 0, 2, -35, 772 },
			["Grimroll|thunderstrike"] = { 0, 1, -8, 467 },
			["Krombopulos|spineshatter"] = { 0, 1, -13, 390 },
			["Proxvostix|spineshatter"] = { 0, 1, -17, 345 },
			["Tenacîty|spineshatter"] = { 0, 1, -18, 345 },
		},
	},
}

