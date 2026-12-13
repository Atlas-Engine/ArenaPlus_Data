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
	built = 1797181155,
	builtText = "2026-12-13 11:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Vemma|spineshatter"] = { 17, 10, 99, 775 },
			["Mblol|spineshatter"] = { 16, 9, -39, 880 },
			["Skullords|spineshatter"] = { 13, 12, -42, 1065 },
			["Carrÿ|spineshatter"] = { 12, 10, 24, 1065 },
			["Crymez|thunderstrike"] = { 11, 10, 17, 995 },
			["Darcula|thunderstrike"] = { 11, 10, 17, 992 },
			["Darkmid|spineshatter"] = { 7, 8, -65, 1004 },
			["Lôlgroundit|spineshatter"] = { 8, 7, -13, 1127 },
			["Palabola|spineshatter"] = { 8, 7, 8, 1065 },
			["Orcabrina|spineshatter"] = { 3, 9, -22, 919 },
			["Sustanøn|spineshatter"] = { 3, 9, -22, 922 },
			["Aespo|spineshatter"] = { 9, 2, -22, 1139 },
			["Sunodaix|spineshatter"] = { 9, 2, 43, 1139 },
			["Iggysmalls|spineshatter"] = { 8, 2, 12, 859 },
			["Névermore|spineshatter"] = { 6, 4, -21, 1245 },
			["Riotx|spineshatter"] = { 8, 2, 6, 870 },
			["Crazymonkeyx|spineshatter"] = { 6, 3, -19, 962 },
			["Hanmeimei|spineshatter"] = { 5, 2, 6, 1294 },
			["Itsrng|spineshatter"] = { 6, 1, 58, 1066 },
			["Qusy|spineshatter"] = { 3, 4, -49, 929 },
			["Trongodx|spineshatter"] = { 5, 2, 8, 1293 },
			["Shadowteenx|spineshatter"] = { 5, 1, 19, 885 },
			["Dapqueue|spineshatter"] = { 0, 5, -38, 1390 },
			["Dominus|spineshatter"] = { 0, 5, -41, 1388 },
			["Ilovejade|spineshatter"] = { 2, 1, -15, 1046 },
			["Invinciblexx|spineshatter"] = { 2, 1, -15, 1035 },
			["Izabelyrg|spineshatter"] = { 1, 1, -5, 969 },
			["Warbunnyx|spineshatter"] = { 0, 2, -35, 1312 },
			["Grimroll|thunderstrike"] = { 0, 1, -8, 1007 },
			["Krombopulos|spineshatter"] = { 0, 1, -13, 930 },
			["Proxvostix|spineshatter"] = { 0, 1, -17, 885 },
			["Tenacîty|spineshatter"] = { 0, 1, -18, 885 },
		},
	},
}

