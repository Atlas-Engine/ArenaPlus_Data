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
	built = 1797163159,
	builtText = "2026-12-13 06:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Vemma|spineshatter"] = { 9, 10, 19, 475 },
			["Mblol|spineshatter"] = { 8, 9, -71, 580 },
			["Orcabrina|spineshatter"] = { 3, 9, -22, 619 },
			["Sustanøn|spineshatter"] = { 3, 9, -22, 622 },
			["Iggysmalls|spineshatter"] = { 8, 1, 29, 559 },
			["Riotx|spineshatter"] = { 8, 1, 23, 570 },
			["Crazymonkeyx|spineshatter"] = { 5, 1, 21, 662 },
			["Shadowteenx|spineshatter"] = { 5, 1, 19, 585 },
			["Crymez|thunderstrike"] = { 3, 2, 34, 695 },
			["Darcula|thunderstrike"] = { 3, 2, 34, 692 },
			["Qusy|spineshatter"] = { 1, 3, -38, 629 },
			["Darkmid|spineshatter"] = { 1, 2, -21, 704 },
			["Izabelyrg|spineshatter"] = { 1, 1, -5, 669 },
			["Grimroll|thunderstrike"] = { 0, 1, -8, 707 },
			["Krombopulos|spineshatter"] = { 0, 1, -13, 630 },
			["Proxvostix|spineshatter"] = { 0, 1, -17, 585 },
			["Tenacîty|spineshatter"] = { 0, 1, -18, 585 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Vemma|spineshatter"] = { 17, 10, 99, 475 },
			["Mblol|spineshatter"] = { 16, 9, -39, 580 },
			["Skullords|spineshatter"] = { 13, 12, -42, 765 },
			["Carrÿ|spineshatter"] = { 12, 10, 24, 765 },
			["Crymez|thunderstrike"] = { 11, 10, 17, 695 },
			["Darcula|thunderstrike"] = { 11, 10, 17, 692 },
			["Darkmid|spineshatter"] = { 7, 8, -65, 704 },
			["Lôlgroundit|spineshatter"] = { 8, 7, -13, 827 },
			["Palabola|spineshatter"] = { 8, 7, 8, 765 },
			["Orcabrina|spineshatter"] = { 3, 9, -22, 619 },
			["Sustanøn|spineshatter"] = { 3, 9, -22, 622 },
			["Aespo|spineshatter"] = { 9, 2, -22, 839 },
			["Sunodaix|spineshatter"] = { 9, 2, 43, 839 },
			["Iggysmalls|spineshatter"] = { 8, 2, 12, 559 },
			["Névermore|spineshatter"] = { 6, 4, -21, 945 },
			["Riotx|spineshatter"] = { 8, 2, 6, 570 },
			["Crazymonkeyx|spineshatter"] = { 6, 3, -19, 662 },
			["Hanmeimei|spineshatter"] = { 5, 2, 6, 994 },
			["Itsrng|spineshatter"] = { 6, 1, 58, 766 },
			["Qusy|spineshatter"] = { 3, 4, -49, 629 },
			["Trongodx|spineshatter"] = { 5, 2, 8, 993 },
			["Shadowteenx|spineshatter"] = { 5, 1, 19, 585 },
			["Dapqueue|spineshatter"] = { 0, 5, -38, 1090 },
			["Dominus|spineshatter"] = { 0, 5, -41, 1088 },
			["Ilovejade|spineshatter"] = { 2, 1, -15, 746 },
			["Invinciblexx|spineshatter"] = { 2, 1, -15, 735 },
			["Izabelyrg|spineshatter"] = { 1, 1, -5, 669 },
			["Warbunnyx|spineshatter"] = { 0, 2, -35, 1012 },
			["Grimroll|thunderstrike"] = { 0, 1, -8, 707 },
			["Krombopulos|spineshatter"] = { 0, 1, -13, 630 },
			["Proxvostix|spineshatter"] = { 0, 1, -17, 585 },
			["Tenacîty|spineshatter"] = { 0, 1, -18, 585 },
		},
	},
}

