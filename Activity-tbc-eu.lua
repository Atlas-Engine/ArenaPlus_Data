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
	built = 1797191960,
	builtText = "2026-12-13 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Séntti|spineshatter"] = { 8, 7, 16, 48 },
			["Vemma|spineshatter"] = { 6, 7, -33, 25 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Séntti|spineshatter"] = { 8, 7, 16, 48 },
			["Vemma|spineshatter"] = { 6, 7, -33, 25 },
			["Eterminator|thunderstrike"] = { 3, 8, -38, 77 },
			["Dapqueue|spineshatter"] = { 7, 0, 55, 139 },
			["Dominus|spineshatter"] = { 7, 0, 53, 138 },
			["Clivv|spineshatter"] = { 2, 4, -46, 98 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Séntti|spineshatter"] = { 8, 7, 16, 48 },
			["Vemma|spineshatter"] = { 6, 7, -33, 25 },
			["Eterminator|thunderstrike"] = { 3, 8, -38, 77 },
			["Dapqueue|spineshatter"] = { 7, 0, 55, 139 },
			["Dominus|spineshatter"] = { 7, 0, 53, 138 },
			["Clivv|spineshatter"] = { 2, 4, -46, 98 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Séntti|spineshatter"] = { 8, 7, 16, 48 },
			["Vemma|spineshatter"] = { 6, 7, -33, 25 },
			["Eterminator|thunderstrike"] = { 3, 8, -38, 77 },
			["Dapqueue|spineshatter"] = { 7, 0, 55, 139 },
			["Dominus|spineshatter"] = { 7, 0, 53, 138 },
			["Clivv|spineshatter"] = { 2, 4, -46, 98 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Vemma|spineshatter"] = { 15, 17, -14, 25 },
			["Carrÿ|spineshatter"] = { 12, 10, 24, 1245 },
			["Crymez|thunderstrike"] = { 11, 10, 17, 1175 },
			["Darcula|thunderstrike"] = { 11, 10, 17, 1172 },
			["Mblol|spineshatter"] = { 8, 9, -71, 1060 },
			["Darkmid|spineshatter"] = { 7, 8, -65, 1184 },
			["Lôlgroundit|spineshatter"] = { 8, 7, -13, 1307 },
			["Palabola|spineshatter"] = { 8, 7, 8, 1245 },
			["Séntti|spineshatter"] = { 8, 7, 16, 48 },
			["Orcabrina|spineshatter"] = { 3, 9, -22, 1099 },
			["Skullords|spineshatter"] = { 3, 9, -54, 1245 },
			["Sustanøn|spineshatter"] = { 3, 9, -22, 1102 },
			["Aespo|spineshatter"] = { 9, 2, -22, 1319 },
			["Eterminator|thunderstrike"] = { 3, 8, -38, 77 },
			["Sunodaix|spineshatter"] = { 9, 2, 43, 1319 },
			["Iggysmalls|spineshatter"] = { 8, 2, 12, 1039 },
			["Névermore|spineshatter"] = { 6, 4, -21, 1425 },
			["Riotx|spineshatter"] = { 8, 2, 6, 1050 },
			["Crazymonkeyx|spineshatter"] = { 6, 3, -19, 1142 },
			["Dapqueue|spineshatter"] = { 7, 0, 55, 139 },
			["Dominus|spineshatter"] = { 7, 0, 53, 138 },
			["Itsrng|spineshatter"] = { 6, 1, 58, 1246 },
			["Qusy|spineshatter"] = { 3, 4, -49, 1109 },
			["Clivv|spineshatter"] = { 2, 4, -46, 98 },
			["Shadowteenx|spineshatter"] = { 5, 1, 19, 1065 },
			["Ilovejade|spineshatter"] = { 2, 1, -15, 1226 },
			["Invinciblexx|spineshatter"] = { 2, 1, -15, 1215 },
			["Izabelyrg|spineshatter"] = { 1, 1, -5, 1149 },
			["Grimroll|thunderstrike"] = { 0, 1, -8, 1187 },
			["Krombopulos|spineshatter"] = { 0, 1, -13, 1110 },
			["Proxvostix|spineshatter"] = { 0, 1, -17, 1065 },
			["Tenacîty|spineshatter"] = { 0, 1, -18, 1065 },
		},
	},
}

