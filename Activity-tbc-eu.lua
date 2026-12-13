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
	built = 1797145167,
	builtText = "2026-12-13 01:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Vemma|spineshatter"] = { 0, 1, -7, 175 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Vemma|spineshatter"] = { 9, 10, 19, 175 },
			["Mblol|spineshatter"] = { 8, 9, -71, 280 },
			["Orcabrina|spineshatter"] = { 3, 9, -22, 319 },
			["Sustanøn|spineshatter"] = { 3, 9, -22, 322 },
			["Iggysmalls|spineshatter"] = { 8, 1, 29, 259 },
			["Riotx|spineshatter"] = { 8, 1, 23, 270 },
			["Shadowteenx|spineshatter"] = { 5, 1, 19, 285 },
			["Krombopulos|spineshatter"] = { 0, 1, -13, 330 },
			["Proxvostix|spineshatter"] = { 0, 1, -17, 285 },
			["Qusy|spineshatter"] = { 0, 1, -13, 329 },
			["Tenacîty|spineshatter"] = { 0, 1, -18, 285 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 15, 9, -45, 280 },
			["Carrÿ|spineshatter"] = { 12, 10, 24, 465 },
			["Crymez|thunderstrike"] = { 11, 10, 17, 395 },
			["Darcula|thunderstrike"] = { 11, 10, 17, 392 },
			["Vemma|spineshatter"] = { 9, 10, 19, 175 },
			["Darkmid|spineshatter"] = { 7, 8, -65, 404 },
			["Lôlgroundit|spineshatter"] = { 8, 7, -13, 527 },
			["Palabola|spineshatter"] = { 8, 7, 8, 465 },
			["Orcabrina|spineshatter"] = { 3, 9, -22, 319 },
			["Skullords|spineshatter"] = { 3, 9, -54, 465 },
			["Sustanøn|spineshatter"] = { 3, 9, -22, 322 },
			["Aespo|spineshatter"] = { 9, 2, -22, 539 },
			["Sunodaix|spineshatter"] = { 9, 2, 43, 539 },
			["Iggysmalls|spineshatter"] = { 8, 2, 12, 259 },
			["Névermore|spineshatter"] = { 6, 4, -21, 645 },
			["Riotx|spineshatter"] = { 8, 2, 6, 270 },
			["Crazymonkeyx|spineshatter"] = { 6, 3, -19, 363 },
			["Hanmeimei|spineshatter"] = { 5, 2, 6, 695 },
			["Itsrng|spineshatter"] = { 6, 1, 58, 466 },
			["Qusy|spineshatter"] = { 3, 4, -49, 329 },
			["Trongodx|spineshatter"] = { 5, 2, 8, 694 },
			["Shadowteenx|spineshatter"] = { 5, 1, 19, 285 },
			["Ilovejade|spineshatter"] = { 2, 1, -15, 446 },
			["Invinciblexx|spineshatter"] = { 2, 1, -15, 435 },
			["Izabelyrg|spineshatter"] = { 1, 1, -5, 369 },
			["Warbunnyx|spineshatter"] = { 0, 2, -35, 712 },
			["Grimroll|thunderstrike"] = { 0, 1, -8, 407 },
			["Krombopulos|spineshatter"] = { 0, 1, -13, 330 },
			["Proxvostix|spineshatter"] = { 0, 1, -17, 285 },
			["Tenacîty|spineshatter"] = { 0, 1, -18, 285 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Vemma|spineshatter"] = { 17, 10, 99, 175 },
			["Mblol|spineshatter"] = { 16, 9, -39, 280 },
			["Skullords|spineshatter"] = { 13, 12, -42, 465 },
			["Carrÿ|spineshatter"] = { 12, 10, 24, 465 },
			["Crymez|thunderstrike"] = { 11, 10, 17, 395 },
			["Darcula|thunderstrike"] = { 11, 10, 17, 392 },
			["Darkmid|spineshatter"] = { 7, 8, -65, 404 },
			["Lôlgroundit|spineshatter"] = { 8, 7, -13, 527 },
			["Palabola|spineshatter"] = { 8, 7, 8, 465 },
			["Orcabrina|spineshatter"] = { 3, 9, -22, 319 },
			["Sustanøn|spineshatter"] = { 3, 9, -22, 322 },
			["Aespo|spineshatter"] = { 9, 2, -22, 539 },
			["Sunodaix|spineshatter"] = { 9, 2, 43, 539 },
			["Iggysmalls|spineshatter"] = { 8, 2, 12, 259 },
			["Névermore|spineshatter"] = { 6, 4, -21, 645 },
			["Riotx|spineshatter"] = { 8, 2, 6, 270 },
			["Crazymonkeyx|spineshatter"] = { 6, 3, -19, 363 },
			["Hanmeimei|spineshatter"] = { 5, 2, 6, 695 },
			["Itsrng|spineshatter"] = { 6, 1, 58, 466 },
			["Qusy|spineshatter"] = { 3, 4, -49, 329 },
			["Trongodx|spineshatter"] = { 5, 2, 8, 694 },
			["Shadowteenx|spineshatter"] = { 5, 1, 19, 285 },
			["Dapqueue|spineshatter"] = { 0, 5, -38, 791 },
			["Dominus|spineshatter"] = { 0, 5, -41, 788 },
			["Ilovejade|spineshatter"] = { 2, 1, -15, 446 },
			["Invinciblexx|spineshatter"] = { 2, 1, -15, 435 },
			["Izabelyrg|spineshatter"] = { 1, 1, -5, 369 },
			["Warbunnyx|spineshatter"] = { 0, 2, -35, 712 },
			["Grimroll|thunderstrike"] = { 0, 1, -8, 407 },
			["Krombopulos|spineshatter"] = { 0, 1, -13, 330 },
			["Proxvostix|spineshatter"] = { 0, 1, -17, 285 },
			["Tenacîty|spineshatter"] = { 0, 1, -18, 285 },
		},
	},
}

