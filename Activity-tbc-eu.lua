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
	built = 1797155959,
	builtText = "2026-12-13 04:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Vemma|spineshatter"] = { 0, 1, -7, 355 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 12, 10, 24, 645 },
			["Crymez|thunderstrike"] = { 11, 10, 17, 575 },
			["Darcula|thunderstrike"] = { 11, 10, 17, 572 },
			["Vemma|spineshatter"] = { 9, 10, 19, 355 },
			["Mblol|spineshatter"] = { 8, 9, -71, 460 },
			["Darkmid|spineshatter"] = { 7, 8, -65, 584 },
			["Lôlgroundit|spineshatter"] = { 8, 7, -13, 707 },
			["Palabola|spineshatter"] = { 8, 7, 8, 645 },
			["Orcabrina|spineshatter"] = { 3, 9, -22, 499 },
			["Sustanøn|spineshatter"] = { 3, 9, -22, 502 },
			["Aespo|spineshatter"] = { 9, 2, -22, 719 },
			["Sunodaix|spineshatter"] = { 9, 2, 43, 719 },
			["Iggysmalls|spineshatter"] = { 8, 2, 12, 439 },
			["Riotx|spineshatter"] = { 8, 2, 6, 450 },
			["Crazymonkeyx|spineshatter"] = { 6, 3, -19, 542 },
			["Itsrng|spineshatter"] = { 6, 1, 58, 646 },
			["Qusy|spineshatter"] = { 3, 4, -49, 509 },
			["Shadowteenx|spineshatter"] = { 5, 1, 19, 465 },
			["Skullords|spineshatter"] = { 2, 3, -13, 645 },
			["Ilovejade|spineshatter"] = { 2, 1, -15, 626 },
			["Invinciblexx|spineshatter"] = { 2, 1, -15, 615 },
			["Izabelyrg|spineshatter"] = { 1, 1, -5, 549 },
			["Grimroll|thunderstrike"] = { 0, 1, -8, 587 },
			["Krombopulos|spineshatter"] = { 0, 1, -13, 510 },
			["Proxvostix|spineshatter"] = { 0, 1, -17, 465 },
			["Tenacîty|spineshatter"] = { 0, 1, -18, 465 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Vemma|spineshatter"] = { 17, 10, 99, 355 },
			["Mblol|spineshatter"] = { 16, 9, -39, 460 },
			["Skullords|spineshatter"] = { 13, 12, -42, 645 },
			["Carrÿ|spineshatter"] = { 12, 10, 24, 645 },
			["Crymez|thunderstrike"] = { 11, 10, 17, 575 },
			["Darcula|thunderstrike"] = { 11, 10, 17, 572 },
			["Darkmid|spineshatter"] = { 7, 8, -65, 584 },
			["Lôlgroundit|spineshatter"] = { 8, 7, -13, 707 },
			["Palabola|spineshatter"] = { 8, 7, 8, 645 },
			["Orcabrina|spineshatter"] = { 3, 9, -22, 499 },
			["Sustanøn|spineshatter"] = { 3, 9, -22, 502 },
			["Aespo|spineshatter"] = { 9, 2, -22, 719 },
			["Sunodaix|spineshatter"] = { 9, 2, 43, 719 },
			["Iggysmalls|spineshatter"] = { 8, 2, 12, 439 },
			["Névermore|spineshatter"] = { 6, 4, -21, 825 },
			["Riotx|spineshatter"] = { 8, 2, 6, 450 },
			["Crazymonkeyx|spineshatter"] = { 6, 3, -19, 542 },
			["Hanmeimei|spineshatter"] = { 5, 2, 6, 874 },
			["Itsrng|spineshatter"] = { 6, 1, 58, 646 },
			["Qusy|spineshatter"] = { 3, 4, -49, 509 },
			["Trongodx|spineshatter"] = { 5, 2, 8, 873 },
			["Shadowteenx|spineshatter"] = { 5, 1, 19, 465 },
			["Dapqueue|spineshatter"] = { 0, 5, -38, 970 },
			["Dominus|spineshatter"] = { 0, 5, -41, 968 },
			["Ilovejade|spineshatter"] = { 2, 1, -15, 626 },
			["Invinciblexx|spineshatter"] = { 2, 1, -15, 615 },
			["Izabelyrg|spineshatter"] = { 1, 1, -5, 549 },
			["Warbunnyx|spineshatter"] = { 0, 2, -35, 892 },
			["Grimroll|thunderstrike"] = { 0, 1, -8, 587 },
			["Krombopulos|spineshatter"] = { 0, 1, -13, 510 },
			["Proxvostix|spineshatter"] = { 0, 1, -17, 465 },
			["Tenacîty|spineshatter"] = { 0, 1, -18, 465 },
		},
	},
}

