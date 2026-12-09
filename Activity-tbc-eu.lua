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
	built = 1796831961,
	builtText = "2026-12-09 10:59 AM",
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
			["Carrÿ|spineshatter"] = { 36, 39, -111, 994 },
			["Lazymann|spineshatter"] = { 36, 37, 91, 994 },
			["Bananagram|spineshatter"] = { 25, 19, 6, 1005 },
			["Iogaila|spineshatter"] = { 17, 13, 35, 1240 },
			["Hanmeimei|spineshatter"] = { 16, 11, 24, 1202 },
			["Trongodx|spineshatter"] = { 16, 11, 45, 1199 },
			["Psychapote|spineshatter"] = { 19, 7, -86, 1005 },
			["Qusy|spineshatter"] = { 19, 7, 87, 1038 },
			["Ellilol|thunderstrike"] = { 14, 6, 119, 1185 },
			["Nimmsi|thunderstrike"] = { 10, 10, -120, 1117 },
			["Phukkhislife|thunderstrike"] = { 10, 10, -81, 1117 },
			["Shadøwsfall|thunderstrike"] = { 14, 6, 119, 1211 },
			["Hurtie|spineshatter"] = { 10, 9, 22, 1039 },
			["Zanven|spineshatter"] = { 10, 9, 22, 1039 },
			["Orcabrina|spineshatter"] = { 7, 10, -11, 1015 },
			["Sustanøn|spineshatter"] = { 7, 10, -11, 1017 },
			["Jaguár|spineshatter"] = { 9, 7, 23, 1005 },
			["Nutcracky|spineshatter"] = { 7, 6, 38, 1049 },
			["Zazazazaa|spineshatter"] = { 6, 5, -39, 1108 },
			["Bernadotte|thunderstrike"] = { 7, 3, 71, 1365 },
			["Doko|spineshatter"] = { 6, 4, 3, 1219 },
			["Monstertilin|thunderstrike"] = { 7, 3, 68, 1365 },
			["Rotarepmi|thunderstrike"] = { 8, 2, 55, 1177 },
			["Vetó|thunderstrike"] = { 8, 2, 62, 1177 },
			["Walida|spineshatter"] = { 6, 4, 3, 1218 },
			["Weatherboy|spineshatter"] = { 4, 6, -35, 1044 },
			["Djznx|thunderstrike"] = { 2, 6, -44, 1185 },
			["Maraani|thunderstrike"] = { 2, 6, -51, 1185 },
			["Mdmaxlockx|spineshatter"] = { 4, 4, 17, 1264 },
			["Mfkaxx|spineshatter"] = { 4, 3, 10, 1038 },
			["Scratm|spineshatter"] = { 3, 4, -60, 1257 },
			["Stupidänimal|spineshatter"] = { 5, 2, -39, 1365 },
			["Brubru|spineshatter"] = { 1, 4, -36, 1044 },
			["Clivv|spineshatter"] = { 1, 4, 5, 958 },
			["Daisyqt|spineshatter"] = { 1, 4, 5, 958 },
			["Lexingtón|spineshatter"] = { 5, 0, 14, 967 },
			["Tiffins|spineshatter"] = { 5, 0, 14, 969 },
			["Ghossupipper|spineshatter"] = { 2, 2, -22, 1185 },
			["Nosoxx|thunderstrike"] = { 1, 3, -29, 1229 },
			["Nøstun|spineshatter"] = { 1, 2, -17, 1005 },
			["Snupydawg|spineshatter"] = { 1, 2, -5, 1164 },
			["Aethèl|spineshatter"] = { 1, 1, -7, 1013 },
			["Chevchenko|thunderstrike"] = { 0, 2, -36, 1342 },
			["Jokersmoker|thunderstrike"] = { 0, 2, -36, 1185 },
			["Skillexe|thunderstrike"] = { 0, 2, -33, 1253 },
			["Skullords|spineshatter"] = { 1, 1, -7, 1038 },
			["Praysx|spineshatter"] = { 1, 0, 0, 1320 },
			["Saptain|spineshatter"] = { 0, 1, -10, 1395 },
			["Sonickan|thunderstrike"] = { 0, 1, -17, 1185 },
		},
		[3] = {
			["Vemma|spineshatter"] = { 10, 1, 35, 1185 },
			["Crabzxtrapzx|spineshatter"] = { 10, 0, 0, 1090 },
			["Ilushqáswd|spineshatter"] = { 10, 0, 44, 1327 },
			["Jaydeenx|spineshatter"] = { 10, 0, 10, 1088 },
			["Jinzpri|spineshatter"] = { 10, 0, 65, 1089 },
			["Mdmaxlockx|spineshatter"] = { 10, 0, 38, 1264 },
			["Praysx|spineshatter"] = { 10, 0, 49, 1320 },
			["Qpidqx|spineshatter"] = { 10, 0, 82, 1090 },
			["Scratm|spineshatter"] = { 10, 0, 21, 1257 },
			["Tbchypè|spineshatter"] = { 10, 0, 10, 1005 },
			["Ghossupipper|spineshatter"] = { 0, 1, -22, 1153 },
			["Weatherboy|spineshatter"] = { 0, 1, -17, 1044 },
		},
	},
}

