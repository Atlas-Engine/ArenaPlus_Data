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
	built = 1796835559,
	builtText = "2026-12-09 11:59 AM",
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
			["Carrÿ|spineshatter"] = { 36, 39, -111, 1054 },
			["Lazymann|spineshatter"] = { 28, 30, 0, 1054 },
			["Bananagram|spineshatter"] = { 25, 19, 6, 1065 },
			["Iogaila|spineshatter"] = { 16, 12, 39, 1300 },
			["Hanmeimei|spineshatter"] = { 16, 11, 24, 1261 },
			["Trongodx|spineshatter"] = { 16, 11, 45, 1259 },
			["Psychapote|spineshatter"] = { 19, 7, -86, 1065 },
			["Qusy|spineshatter"] = { 19, 7, 87, 1098 },
			["Ellilol|thunderstrike"] = { 14, 6, 119, 1245 },
			["Nimmsi|thunderstrike"] = { 10, 10, -120, 1177 },
			["Phukkhislife|thunderstrike"] = { 10, 10, -81, 1177 },
			["Shadøwsfall|thunderstrike"] = { 14, 6, 119, 1271 },
			["Hurtie|spineshatter"] = { 10, 9, 22, 1099 },
			["Zanven|spineshatter"] = { 10, 9, 22, 1099 },
			["Orcabrina|spineshatter"] = { 7, 10, -11, 1075 },
			["Sustanøn|spineshatter"] = { 7, 10, -11, 1077 },
			["Jaguár|spineshatter"] = { 9, 7, 23, 1065 },
			["Nutcracky|spineshatter"] = { 7, 5, 46, 1109 },
			["Zazazazaa|spineshatter"] = { 6, 5, -39, 1168 },
			["Bernadotte|thunderstrike"] = { 7, 3, 71, 1425 },
			["Doko|spineshatter"] = { 6, 4, 3, 1279 },
			["Monstertilin|thunderstrike"] = { 7, 3, 68, 1425 },
			["Rotarepmi|thunderstrike"] = { 8, 2, 55, 1237 },
			["Vetó|thunderstrike"] = { 8, 2, 62, 1237 },
			["Walida|spineshatter"] = { 6, 4, 3, 1278 },
			["Weatherboy|spineshatter"] = { 4, 6, -35, 1104 },
			["Djznx|thunderstrike"] = { 2, 6, -44, 1245 },
			["Maraani|thunderstrike"] = { 2, 6, -51, 1245 },
			["Mdmaxlockx|spineshatter"] = { 4, 4, 17, 1324 },
			["Mfkaxx|spineshatter"] = { 4, 3, 10, 1098 },
			["Scratm|spineshatter"] = { 3, 4, -60, 1317 },
			["Stupidänimal|spineshatter"] = { 5, 2, -39, 1425 },
			["Clivv|spineshatter"] = { 1, 4, 5, 1018 },
			["Daisyqt|spineshatter"] = { 1, 4, 5, 1018 },
			["Lexingtón|spineshatter"] = { 5, 0, 14, 1027 },
			["Tiffins|spineshatter"] = { 5, 0, 14, 1029 },
			["Brubru|spineshatter"] = { 1, 3, -28, 1103 },
			["Ghossupipper|spineshatter"] = { 2, 2, -22, 1245 },
			["Nosoxx|thunderstrike"] = { 1, 3, -29, 1289 },
			["Nøstun|spineshatter"] = { 1, 2, -17, 1065 },
			["Snupydawg|spineshatter"] = { 1, 2, -5, 1224 },
			["Aethèl|spineshatter"] = { 1, 1, -7, 1073 },
			["Chevchenko|thunderstrike"] = { 0, 2, -36, 1402 },
			["Jokersmoker|thunderstrike"] = { 0, 2, -36, 1245 },
			["Skillexe|thunderstrike"] = { 0, 2, -33, 1313 },
			["Skullords|spineshatter"] = { 1, 1, -7, 1098 },
			["Praysx|spineshatter"] = { 1, 0, 0, 1380 },
			["Sonickan|thunderstrike"] = { 0, 1, -17, 1245 },
		},
		[3] = {
			["Vemma|spineshatter"] = { 10, 1, 35, 1245 },
			["Crabzxtrapzx|spineshatter"] = { 10, 0, 0, 1150 },
			["Ilushqáswd|spineshatter"] = { 10, 0, 44, 1387 },
			["Jaydeenx|spineshatter"] = { 10, 0, 10, 1148 },
			["Jinzpri|spineshatter"] = { 10, 0, 65, 1149 },
			["Mdmaxlockx|spineshatter"] = { 10, 0, 38, 1324 },
			["Praysx|spineshatter"] = { 10, 0, 49, 1380 },
			["Qpidqx|spineshatter"] = { 10, 0, 82, 1150 },
			["Scratm|spineshatter"] = { 10, 0, 21, 1317 },
			["Tbchypè|spineshatter"] = { 10, 0, 10, 1065 },
			["Ghossupipper|spineshatter"] = { 0, 1, -22, 1213 },
			["Weatherboy|spineshatter"] = { 0, 1, -17, 1104 },
		},
	},
}

