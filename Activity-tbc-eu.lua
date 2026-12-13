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
	built = 1797188365,
	builtText = "2026-12-13 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Eterminator|thunderstrike"] = { 3, 8, -38, 17 },
			["Clivv|spineshatter"] = { 2, 4, -46, 38 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Eterminator|thunderstrike"] = { 3, 8, -38, 17 },
			["Dapqueue|spineshatter"] = { 7, 0, 55, 79 },
			["Dominus|spineshatter"] = { 7, 0, 53, 78 },
			["Clivv|spineshatter"] = { 2, 4, -46, 38 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Eterminator|thunderstrike"] = { 3, 8, -38, 17 },
			["Dapqueue|spineshatter"] = { 7, 0, 55, 79 },
			["Dominus|spineshatter"] = { 7, 0, 53, 78 },
			["Clivv|spineshatter"] = { 2, 4, -46, 38 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Eterminator|thunderstrike"] = { 3, 8, -38, 17 },
			["Dapqueue|spineshatter"] = { 7, 0, 55, 79 },
			["Dominus|spineshatter"] = { 7, 0, 53, 78 },
			["Clivv|spineshatter"] = { 2, 4, -46, 38 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 15, 9, -45, 1000 },
			["Carrÿ|spineshatter"] = { 12, 10, 24, 1185 },
			["Crymez|thunderstrike"] = { 11, 10, 17, 1115 },
			["Darcula|thunderstrike"] = { 11, 10, 17, 1112 },
			["Vemma|spineshatter"] = { 9, 10, 19, 895 },
			["Darkmid|spineshatter"] = { 7, 8, -65, 1124 },
			["Lôlgroundit|spineshatter"] = { 8, 7, -13, 1247 },
			["Palabola|spineshatter"] = { 8, 7, 8, 1185 },
			["Orcabrina|spineshatter"] = { 3, 9, -22, 1039 },
			["Skullords|spineshatter"] = { 3, 9, -54, 1185 },
			["Sustanøn|spineshatter"] = { 3, 9, -22, 1042 },
			["Aespo|spineshatter"] = { 9, 2, -22, 1259 },
			["Eterminator|thunderstrike"] = { 3, 8, -38, 17 },
			["Sunodaix|spineshatter"] = { 9, 2, 43, 1259 },
			["Iggysmalls|spineshatter"] = { 8, 2, 12, 979 },
			["Névermore|spineshatter"] = { 6, 4, -21, 1365 },
			["Riotx|spineshatter"] = { 8, 2, 6, 990 },
			["Crazymonkeyx|spineshatter"] = { 6, 3, -19, 1083 },
			["Dapqueue|spineshatter"] = { 7, 0, 55, 79 },
			["Dominus|spineshatter"] = { 7, 0, 53, 78 },
			["Hanmeimei|spineshatter"] = { 5, 2, 6, 1415 },
			["Itsrng|spineshatter"] = { 6, 1, 58, 1186 },
			["Qusy|spineshatter"] = { 3, 4, -49, 1049 },
			["Trongodx|spineshatter"] = { 5, 2, 8, 1414 },
			["Clivv|spineshatter"] = { 2, 4, -46, 38 },
			["Shadowteenx|spineshatter"] = { 5, 1, 19, 1005 },
			["Ilovejade|spineshatter"] = { 2, 1, -15, 1166 },
			["Invinciblexx|spineshatter"] = { 2, 1, -15, 1155 },
			["Izabelyrg|spineshatter"] = { 1, 1, -5, 1089 },
			["Warbunnyx|spineshatter"] = { 0, 2, -35, 1432 },
			["Grimroll|thunderstrike"] = { 0, 1, -8, 1127 },
			["Krombopulos|spineshatter"] = { 0, 1, -13, 1050 },
			["Proxvostix|spineshatter"] = { 0, 1, -17, 1005 },
			["Tenacîty|spineshatter"] = { 0, 1, -18, 1005 },
		},
	},
}

