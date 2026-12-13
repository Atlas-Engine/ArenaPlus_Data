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
	built = 1797159558,
	builtText = "2026-12-13 05:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 12, 10, 24, 705 },
			["Crymez|thunderstrike"] = { 11, 10, 17, 635 },
			["Darcula|thunderstrike"] = { 11, 10, 17, 632 },
			["Vemma|spineshatter"] = { 9, 10, 19, 415 },
			["Mblol|spineshatter"] = { 8, 9, -71, 520 },
			["Palabola|spineshatter"] = { 8, 7, 8, 705 },
			["Orcabrina|spineshatter"] = { 3, 9, -22, 559 },
			["Sustanøn|spineshatter"] = { 3, 9, -22, 562 },
			["Iggysmalls|spineshatter"] = { 8, 2, 12, 499 },
			["Riotx|spineshatter"] = { 8, 2, 6, 510 },
			["Crazymonkeyx|spineshatter"] = { 6, 3, -19, 602 },
			["Itsrng|spineshatter"] = { 6, 1, 58, 706 },
			["Qusy|spineshatter"] = { 3, 4, -49, 569 },
			["Shadowteenx|spineshatter"] = { 5, 1, 19, 525 },
			["Skullords|spineshatter"] = { 2, 3, -13, 705 },
			["Darkmid|spineshatter"] = { 1, 2, -21, 644 },
			["Ilovejade|spineshatter"] = { 2, 1, -15, 686 },
			["Invinciblexx|spineshatter"] = { 2, 1, -15, 675 },
			["Izabelyrg|spineshatter"] = { 1, 1, -5, 609 },
			["Grimroll|thunderstrike"] = { 0, 1, -8, 647 },
			["Krombopulos|spineshatter"] = { 0, 1, -13, 570 },
			["Proxvostix|spineshatter"] = { 0, 1, -17, 525 },
			["Tenacîty|spineshatter"] = { 0, 1, -18, 525 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Vemma|spineshatter"] = { 17, 10, 99, 415 },
			["Mblol|spineshatter"] = { 16, 9, -39, 520 },
			["Skullords|spineshatter"] = { 13, 12, -42, 705 },
			["Carrÿ|spineshatter"] = { 12, 10, 24, 705 },
			["Crymez|thunderstrike"] = { 11, 10, 17, 635 },
			["Darcula|thunderstrike"] = { 11, 10, 17, 632 },
			["Darkmid|spineshatter"] = { 7, 8, -65, 644 },
			["Lôlgroundit|spineshatter"] = { 8, 7, -13, 767 },
			["Palabola|spineshatter"] = { 8, 7, 8, 705 },
			["Orcabrina|spineshatter"] = { 3, 9, -22, 559 },
			["Sustanøn|spineshatter"] = { 3, 9, -22, 562 },
			["Aespo|spineshatter"] = { 9, 2, -22, 779 },
			["Sunodaix|spineshatter"] = { 9, 2, 43, 779 },
			["Iggysmalls|spineshatter"] = { 8, 2, 12, 499 },
			["Névermore|spineshatter"] = { 6, 4, -21, 885 },
			["Riotx|spineshatter"] = { 8, 2, 6, 510 },
			["Crazymonkeyx|spineshatter"] = { 6, 3, -19, 602 },
			["Hanmeimei|spineshatter"] = { 5, 2, 6, 934 },
			["Itsrng|spineshatter"] = { 6, 1, 58, 706 },
			["Qusy|spineshatter"] = { 3, 4, -49, 569 },
			["Trongodx|spineshatter"] = { 5, 2, 8, 933 },
			["Shadowteenx|spineshatter"] = { 5, 1, 19, 525 },
			["Dapqueue|spineshatter"] = { 0, 5, -38, 1030 },
			["Dominus|spineshatter"] = { 0, 5, -41, 1028 },
			["Ilovejade|spineshatter"] = { 2, 1, -15, 686 },
			["Invinciblexx|spineshatter"] = { 2, 1, -15, 675 },
			["Izabelyrg|spineshatter"] = { 1, 1, -5, 609 },
			["Warbunnyx|spineshatter"] = { 0, 2, -35, 952 },
			["Grimroll|thunderstrike"] = { 0, 1, -8, 647 },
			["Krombopulos|spineshatter"] = { 0, 1, -13, 570 },
			["Proxvostix|spineshatter"] = { 0, 1, -17, 525 },
			["Tenacîty|spineshatter"] = { 0, 1, -18, 525 },
		},
	},
}

