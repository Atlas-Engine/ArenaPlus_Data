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
	built = 1797166759,
	builtText = "2026-12-13 07:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Vemma|spineshatter"] = { 9, 10, 19, 535 },
			["Mblol|spineshatter"] = { 8, 9, -71, 640 },
			["Orcabrina|spineshatter"] = { 3, 9, -22, 679 },
			["Sustanøn|spineshatter"] = { 3, 9, -22, 682 },
			["Iggysmalls|spineshatter"] = { 8, 1, 29, 619 },
			["Riotx|spineshatter"] = { 8, 1, 23, 630 },
			["Shadowteenx|spineshatter"] = { 5, 1, 19, 645 },
			["Krombopulos|spineshatter"] = { 0, 1, -13, 690 },
			["Proxvostix|spineshatter"] = { 0, 1, -17, 645 },
			["Qusy|spineshatter"] = { 0, 1, -13, 689 },
			["Tenacîty|spineshatter"] = { 0, 1, -18, 645 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Vemma|spineshatter"] = { 17, 10, 99, 535 },
			["Mblol|spineshatter"] = { 16, 9, -39, 640 },
			["Skullords|spineshatter"] = { 13, 12, -42, 825 },
			["Carrÿ|spineshatter"] = { 12, 10, 24, 825 },
			["Crymez|thunderstrike"] = { 11, 10, 17, 755 },
			["Darcula|thunderstrike"] = { 11, 10, 17, 752 },
			["Darkmid|spineshatter"] = { 7, 8, -65, 764 },
			["Lôlgroundit|spineshatter"] = { 8, 7, -13, 887 },
			["Palabola|spineshatter"] = { 8, 7, 8, 825 },
			["Orcabrina|spineshatter"] = { 3, 9, -22, 679 },
			["Sustanøn|spineshatter"] = { 3, 9, -22, 682 },
			["Aespo|spineshatter"] = { 9, 2, -22, 899 },
			["Sunodaix|spineshatter"] = { 9, 2, 43, 899 },
			["Iggysmalls|spineshatter"] = { 8, 2, 12, 619 },
			["Névermore|spineshatter"] = { 6, 4, -21, 1005 },
			["Riotx|spineshatter"] = { 8, 2, 6, 630 },
			["Crazymonkeyx|spineshatter"] = { 6, 3, -19, 722 },
			["Hanmeimei|spineshatter"] = { 5, 2, 6, 1054 },
			["Itsrng|spineshatter"] = { 6, 1, 58, 826 },
			["Qusy|spineshatter"] = { 3, 4, -49, 689 },
			["Trongodx|spineshatter"] = { 5, 2, 8, 1053 },
			["Shadowteenx|spineshatter"] = { 5, 1, 19, 645 },
			["Dapqueue|spineshatter"] = { 0, 5, -38, 1150 },
			["Dominus|spineshatter"] = { 0, 5, -41, 1148 },
			["Ilovejade|spineshatter"] = { 2, 1, -15, 806 },
			["Invinciblexx|spineshatter"] = { 2, 1, -15, 795 },
			["Izabelyrg|spineshatter"] = { 1, 1, -5, 729 },
			["Warbunnyx|spineshatter"] = { 0, 2, -35, 1072 },
			["Grimroll|thunderstrike"] = { 0, 1, -8, 767 },
			["Krombopulos|spineshatter"] = { 0, 1, -13, 690 },
			["Proxvostix|spineshatter"] = { 0, 1, -17, 645 },
			["Tenacîty|spineshatter"] = { 0, 1, -18, 645 },
		},
	},
}

