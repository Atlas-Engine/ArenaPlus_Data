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
	built = 1796839161,
	builtText = "2026-12-09 12:59 PM",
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
			["Carrÿ|spineshatter"] = { 28, 30, -77, 1114 },
			["Bananagram|spineshatter"] = { 23, 15, 44, 1125 },
			["Iogaila|spineshatter"] = { 16, 12, 39, 1360 },
			["Hanmeimei|spineshatter"] = { 16, 11, 24, 1322 },
			["Trongodx|spineshatter"] = { 16, 11, 45, 1319 },
			["Psychapote|spineshatter"] = { 19, 7, -86, 1125 },
			["Qusy|spineshatter"] = { 19, 7, 87, 1158 },
			["Ellilol|thunderstrike"] = { 14, 6, 119, 1305 },
			["Nimmsi|thunderstrike"] = { 10, 10, -120, 1237 },
			["Phukkhislife|thunderstrike"] = { 10, 10, -81, 1237 },
			["Shadøwsfall|thunderstrike"] = { 14, 6, 119, 1331 },
			["Hurtie|spineshatter"] = { 10, 9, 22, 1159 },
			["Zanven|spineshatter"] = { 10, 9, 22, 1159 },
			["Orcabrina|spineshatter"] = { 7, 10, -11, 1135 },
			["Sustanøn|spineshatter"] = { 7, 10, -11, 1137 },
			["Jaguár|spineshatter"] = { 9, 4, 55, 1125 },
			["Nutcracky|spineshatter"] = { 7, 5, 46, 1169 },
			["Zazazazaa|spineshatter"] = { 6, 5, -39, 1228 },
			["Rotarepmi|thunderstrike"] = { 8, 2, 55, 1297 },
			["Vetó|thunderstrike"] = { 8, 2, 62, 1297 },
			["Doko|spineshatter"] = { 5, 4, -5, 1339 },
			["Walida|spineshatter"] = { 5, 4, -5, 1338 },
			["Weatherboy|spineshatter"] = { 4, 5, -25, 1164 },
			["Djznx|thunderstrike"] = { 2, 6, -44, 1305 },
			["Maraani|thunderstrike"] = { 2, 6, -51, 1305 },
			["Mdmaxlockx|spineshatter"] = { 4, 4, 17, 1384 },
			["Mfkaxx|spineshatter"] = { 4, 3, 10, 1158 },
			["Scratm|spineshatter"] = { 3, 4, -60, 1377 },
			["Clivv|spineshatter"] = { 1, 4, 5, 1078 },
			["Daisyqt|spineshatter"] = { 1, 4, 5, 1078 },
			["Lexingtón|spineshatter"] = { 5, 0, 14, 1087 },
			["Tiffins|spineshatter"] = { 5, 0, 14, 1089 },
			["Brubru|spineshatter"] = { 1, 3, -28, 1164 },
			["Ghossupipper|spineshatter"] = { 2, 2, -22, 1305 },
			["Nosoxx|thunderstrike"] = { 1, 3, -29, 1349 },
			["Nøstun|spineshatter"] = { 1, 2, -17, 1125 },
			["Snupydawg|spineshatter"] = { 1, 2, -5, 1284 },
			["Aethèl|spineshatter"] = { 1, 1, -7, 1133 },
			["Jokersmoker|thunderstrike"] = { 0, 2, -36, 1305 },
			["Skillexe|thunderstrike"] = { 0, 2, -33, 1373 },
			["Skullords|spineshatter"] = { 1, 1, -7, 1158 },
			["Praysx|spineshatter"] = { 1, 0, 0, 1440 },
			["Sonickan|thunderstrike"] = { 0, 1, -17, 1305 },
		},
		[3] = {
			["Vemma|spineshatter"] = { 10, 1, 35, 1305 },
			["Crabzxtrapzx|spineshatter"] = { 10, 0, 0, 1210 },
			["Jaydeenx|spineshatter"] = { 10, 0, 10, 1208 },
			["Jinzpri|spineshatter"] = { 10, 0, 65, 1209 },
			["Qpidqx|spineshatter"] = { 10, 0, 82, 1210 },
			["Scratm|spineshatter"] = { 10, 0, 21, 1377 },
			["Tbchypè|spineshatter"] = { 10, 0, 10, 1125 },
			["Mdmaxlockx|spineshatter"] = { 5, 0, 22, 1384 },
			["Praysx|spineshatter"] = { 5, 0, 25, 1440 },
			["Ghossupipper|spineshatter"] = { 0, 1, -22, 1273 },
			["Weatherboy|spineshatter"] = { 0, 1, -17, 1164 },
		},
	},
}

