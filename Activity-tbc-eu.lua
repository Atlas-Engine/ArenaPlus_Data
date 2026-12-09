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
	built = 1796842764,
	builtText = "2026-12-09 01:59 PM",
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
			["Carrÿ|spineshatter"] = { 28, 30, -77, 1174 },
			["Bananagram|spineshatter"] = { 23, 15, 44, 1185 },
			["Iogaila|spineshatter"] = { 16, 12, 39, 1420 },
			["Hanmeimei|spineshatter"] = { 16, 11, 24, 1382 },
			["Trongodx|spineshatter"] = { 16, 11, 45, 1379 },
			["Psychapote|spineshatter"] = { 19, 7, -86, 1185 },
			["Qusy|spineshatter"] = { 19, 7, 87, 1218 },
			["Nimmsi|thunderstrike"] = { 10, 10, -120, 1297 },
			["Phukkhislife|thunderstrike"] = { 10, 10, -81, 1297 },
			["Shadøwsfall|thunderstrike"] = { 14, 6, 119, 1391 },
			["Hurtie|spineshatter"] = { 10, 9, 22, 1219 },
			["Zanven|spineshatter"] = { 10, 9, 22, 1219 },
			["Orcabrina|spineshatter"] = { 7, 10, -11, 1195 },
			["Sustanøn|spineshatter"] = { 7, 10, -11, 1197 },
			["Jaguár|spineshatter"] = { 9, 4, 55, 1185 },
			["Nutcracky|spineshatter"] = { 7, 5, 46, 1229 },
			["Zazazazaa|spineshatter"] = { 6, 5, -39, 1288 },
			["Rotarepmi|thunderstrike"] = { 8, 2, 55, 1358 },
			["Vetó|thunderstrike"] = { 8, 2, 62, 1357 },
			["Weatherboy|spineshatter"] = { 4, 5, -25, 1224 },
			["Djznx|thunderstrike"] = { 2, 6, -44, 1365 },
			["Ellilol|thunderstrike"] = { 6, 2, 62, 1365 },
			["Maraani|thunderstrike"] = { 2, 6, -51, 1365 },
			["Mfkaxx|spineshatter"] = { 4, 3, 10, 1218 },
			["Scratm|spineshatter"] = { 3, 4, -60, 1437 },
			["Clivv|spineshatter"] = { 1, 4, 5, 1138 },
			["Daisyqt|spineshatter"] = { 1, 4, 5, 1138 },
			["Doko|spineshatter"] = { 3, 2, 8, 1399 },
			["Lexingtón|spineshatter"] = { 5, 0, 14, 1148 },
			["Tiffins|spineshatter"] = { 5, 0, 14, 1149 },
			["Walida|spineshatter"] = { 3, 2, 8, 1398 },
			["Brubru|spineshatter"] = { 1, 3, -28, 1224 },
			["Ghossupipper|spineshatter"] = { 2, 2, -22, 1365 },
			["Nosoxx|thunderstrike"] = { 1, 3, -29, 1410 },
			["Nøstun|spineshatter"] = { 1, 2, -17, 1185 },
			["Snupydawg|spineshatter"] = { 1, 2, -5, 1344 },
			["Aethèl|spineshatter"] = { 1, 1, -7, 1193 },
			["Jokersmoker|thunderstrike"] = { 0, 2, -36, 1365 },
			["Skillexe|thunderstrike"] = { 0, 2, -33, 1433 },
			["Skullords|spineshatter"] = { 1, 1, -7, 1218 },
			["Sonickan|thunderstrike"] = { 0, 1, -17, 1365 },
		},
		[3] = {
			["Vemma|spineshatter"] = { 10, 1, 35, 1365 },
			["Crabzxtrapzx|spineshatter"] = { 10, 0, 0, 1270 },
			["Jaydeenx|spineshatter"] = { 10, 0, 10, 1269 },
			["Jinzpri|spineshatter"] = { 10, 0, 65, 1269 },
			["Qpidqx|spineshatter"] = { 10, 0, 82, 1270 },
			["Scratm|spineshatter"] = { 10, 0, 21, 1437 },
			["Tbchypè|spineshatter"] = { 10, 0, 10, 1185 },
			["Ghossupipper|spineshatter"] = { 0, 1, -22, 1333 },
			["Weatherboy|spineshatter"] = { 0, 1, -17, 1224 },
		},
	},
}

