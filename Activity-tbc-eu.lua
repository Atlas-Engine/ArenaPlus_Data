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
	built = 1797951554,
	builtText = "2026-12-22 09:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Empted|thunderstrike"] = { 0, 5, -36, 14 },
			["Haxal|thunderstrike"] = { 0, 5, -44, 21 },
			["Exehnp|spineshatter"] = { 4, 0, 21, 17 },
			["Lotorx|spineshatter"] = { 4, 0, 28, 17 },
			["Thanora|spineshatter"] = { 1, 3, -21, 17 },
			["Cyklarn|spineshatter"] = { 1, 1, -1, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Empted|thunderstrike"] = { 0, 5, -36, 14 },
			["Haxal|thunderstrike"] = { 0, 5, -44, 21 },
			["Exehnp|spineshatter"] = { 4, 0, 21, 17 },
			["Lotorx|spineshatter"] = { 4, 0, 28, 17 },
			["Thanora|spineshatter"] = { 1, 3, -21, 17 },
			["Cyklarn|spineshatter"] = { 1, 1, -1, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Empted|thunderstrike"] = { 0, 5, -36, 14 },
			["Haxal|thunderstrike"] = { 0, 5, -44, 21 },
			["Exehnp|spineshatter"] = { 4, 0, 21, 17 },
			["Lotorx|spineshatter"] = { 4, 0, 28, 17 },
			["Thanora|spineshatter"] = { 1, 3, -21, 17 },
			["Cyklarn|spineshatter"] = { 1, 1, -1, 45 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Empted|thunderstrike"] = { 0, 5, -36, 14 },
			["Haxal|thunderstrike"] = { 0, 5, -44, 21 },
			["Exehnp|spineshatter"] = { 4, 0, 21, 17 },
			["Lotorx|spineshatter"] = { 4, 0, 28, 17 },
			["Thanora|spineshatter"] = { 1, 3, -21, 17 },
			["Cyklarn|spineshatter"] = { 1, 1, -1, 45 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 15, 12, 6, 1127 },
			["Skullords|spineshatter"] = { 15, 12, 78, 1070 },
			["Ellilol|thunderstrike"] = { 10, 15, -62, 1022 },
			["Shadøwsfall|thunderstrike"] = { 10, 15, -62, 1025 },
			["Mblol|spineshatter"] = { 11, 10, -32, 1125 },
			["Xiaohong|spineshatter"] = { 10, 9, -17, 1197 },
			["Koeter|spineshatter"] = { 14, 4, 40, 1036 },
			["Tamár|spineshatter"] = { 14, 4, 43, 1034 },
			["Thadoraa|spineshatter"] = { 8, 9, -6, 1140 },
			["Kiirbylølz|thunderstrike"] = { 7, 7, 5, 1091 },
			["Skillexe|thunderstrike"] = { 7, 7, -12, 1082 },
			["Monstr|thunderstrike"] = { 11, 2, 43, 951 },
			["Bananagram|spineshatter"] = { 7, 4, 34, 1017 },
			["Forksache|spineshatter"] = { 6, 5, 22, 1040 },
			["Greåzy|spineshatter"] = { 7, 4, 49, 1245 },
			["Jaguár|spineshatter"] = { 7, 4, 31, 1016 },
			["Nennx|spineshatter"] = { 6, 5, 20, 1040 },
			["Nosoxx|thunderstrike"] = { 4, 7, -45, 1033 },
			["Sonickan|thunderstrike"] = { 6, 5, -2, 1152 },
			["Zizzap|spineshatter"] = { 7, 4, 23, 1244 },
			["Öt|spineshatter"] = { 5, 5, -22, 1247 },
			["Quernx|spineshatter"] = { 6, 4, -16, 1025 },
			["Stupidänimal|spineshatter"] = { 6, 4, -14, 1024 },
			["Notagainqt|spineshatter"] = { 5, 4, -22, 1252 },
			["Kugellblitz|spineshatter"] = { 4, 4, -11, 1106 },
			["Qusy|spineshatter"] = { 4, 4, -33, 945 },
			["Tchiin|thunderstrike"] = { 2, 6, -72, 1102 },
			["Flindy|spineshatter"] = { 1, 5, -85, 945 },
			["Empted|thunderstrike"] = { 0, 5, -36, 14 },
			["Haxal|thunderstrike"] = { 0, 5, -44, 21 },
			["Malté|spineshatter"] = { 4, 1, -5, 1125 },
			["Qpidq|spineshatter"] = { 4, 1, 60, 1260 },
			["Exehnp|spineshatter"] = { 4, 0, 21, 17 },
			["Imgæy|spineshatter"] = { 3, 1, 8, 1009 },
			["Lotorx|spineshatter"] = { 4, 0, 28, 17 },
			["Neepz|spineshatter"] = { 4, 0, 18, 1407 },
			["Primár|spineshatter"] = { 3, 1, 10, 1009 },
			["Tbchypè|spineshatter"] = { 4, 0, 15, 1407 },
			["Thanora|spineshatter"] = { 1, 3, -21, 17 },
			["Guzimir|spineshatter"] = { 3, 0, 19, 1176 },
			["Proxvostix|spineshatter"] = { 3, 0, 14, 1176 },
			["Syztem|spineshatter"] = { 3, 0, 12, 1226 },
			["Cyklarn|spineshatter"] = { 1, 1, -1, 45 },
			["Instantv|spineshatter"] = { 1, 0, 6, 1024 },
			["Spartanv|spineshatter"] = { 1, 0, 5, 945 },
		},
	},
}

