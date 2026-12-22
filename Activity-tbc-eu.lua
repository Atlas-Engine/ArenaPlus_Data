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
	built = 1797958755,
	builtText = "2026-12-22 11:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 7, 9, 5, 20 },
			["Syztem|spineshatter"] = { 4, 9, -60, 34 },
			["Nutcracky|spineshatter"] = { 4, 4, 40, 25 },
			["Nimmsi|thunderstrike"] = { 4, 3, 37, 49 },
			["Phukkhislife|thunderstrike"] = { 4, 3, 41, 49 },
			["Venthyr|spineshatter"] = { 3, 2, -19, 56 },
			["Minpoggers|spineshatter"] = { 1, 3, -39, 56 },
			["Psychapeute|spineshatter"] = { 2, 1, -21, 26 },
			["Zeby|spineshatter"] = { 2, 1, -17, 26 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 7, 9, 5, 20 },
			["Syztem|spineshatter"] = { 4, 9, -60, 34 },
			["Cyklarn|spineshatter"] = { 7, 4, 14, 82 },
			["Thanora|spineshatter"] = { 7, 4, -8, 82 },
			["Nutcracky|spineshatter"] = { 4, 4, 40, 25 },
			["Nimmsi|thunderstrike"] = { 4, 3, 37, 49 },
			["Phukkhislife|thunderstrike"] = { 4, 3, 41, 49 },
			["Empted|thunderstrike"] = { 0, 5, -36, 134 },
			["Haxal|thunderstrike"] = { 0, 5, -44, 141 },
			["Venthyr|spineshatter"] = { 3, 2, -19, 56 },
			["Exehnp|spineshatter"] = { 4, 0, 21, 137 },
			["Lotorx|spineshatter"] = { 4, 0, 28, 137 },
			["Minpoggers|spineshatter"] = { 1, 3, -39, 56 },
			["Kugellblitz|spineshatter"] = { 1, 2, -5, 90 },
			["Psychapeute|spineshatter"] = { 2, 1, -21, 26 },
			["Saumagén|spineshatter"] = { 3, 0, 40, 128 },
			["Zeby|spineshatter"] = { 2, 1, -17, 26 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 7, 9, 5, 20 },
			["Syztem|spineshatter"] = { 4, 9, -60, 34 },
			["Cyklarn|spineshatter"] = { 7, 4, 14, 82 },
			["Thanora|spineshatter"] = { 7, 4, -8, 82 },
			["Nutcracky|spineshatter"] = { 4, 4, 40, 25 },
			["Nimmsi|thunderstrike"] = { 4, 3, 37, 49 },
			["Phukkhislife|thunderstrike"] = { 4, 3, 41, 49 },
			["Empted|thunderstrike"] = { 0, 5, -36, 134 },
			["Haxal|thunderstrike"] = { 0, 5, -44, 141 },
			["Venthyr|spineshatter"] = { 3, 2, -19, 56 },
			["Exehnp|spineshatter"] = { 4, 0, 21, 137 },
			["Lotorx|spineshatter"] = { 4, 0, 28, 137 },
			["Minpoggers|spineshatter"] = { 1, 3, -39, 56 },
			["Kugellblitz|spineshatter"] = { 1, 2, -5, 90 },
			["Psychapeute|spineshatter"] = { 2, 1, -21, 26 },
			["Saumagén|spineshatter"] = { 3, 0, 40, 128 },
			["Zeby|spineshatter"] = { 2, 1, -17, 26 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 7, 9, 5, 20 },
			["Syztem|spineshatter"] = { 4, 9, -60, 34 },
			["Cyklarn|spineshatter"] = { 7, 4, 14, 82 },
			["Thanora|spineshatter"] = { 7, 4, -8, 82 },
			["Nutcracky|spineshatter"] = { 4, 4, 40, 25 },
			["Nimmsi|thunderstrike"] = { 4, 3, 37, 49 },
			["Phukkhislife|thunderstrike"] = { 4, 3, 41, 49 },
			["Empted|thunderstrike"] = { 0, 5, -36, 134 },
			["Haxal|thunderstrike"] = { 0, 5, -44, 141 },
			["Venthyr|spineshatter"] = { 3, 2, -19, 56 },
			["Exehnp|spineshatter"] = { 4, 0, 21, 137 },
			["Lotorx|spineshatter"] = { 4, 0, 28, 137 },
			["Minpoggers|spineshatter"] = { 1, 3, -39, 56 },
			["Kugellblitz|spineshatter"] = { 1, 2, -5, 90 },
			["Psychapeute|spineshatter"] = { 2, 1, -21, 26 },
			["Saumagén|spineshatter"] = { 3, 0, 40, 128 },
			["Zeby|spineshatter"] = { 2, 1, -17, 26 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 18, 15, 5, 20 },
			["Izabelyrg|spineshatter"] = { 15, 12, 6, 1247 },
			["Skullords|spineshatter"] = { 15, 12, 78, 1190 },
			["Ellilol|thunderstrike"] = { 10, 15, -62, 1142 },
			["Shadøwsfall|thunderstrike"] = { 10, 15, -62, 1145 },
			["Xiaohong|spineshatter"] = { 10, 9, -17, 1317 },
			["Koeter|spineshatter"] = { 14, 4, 40, 1156 },
			["Tamár|spineshatter"] = { 14, 4, 43, 1154 },
			["Thadoraa|spineshatter"] = { 8, 9, -6, 1260 },
			["Syztem|spineshatter"] = { 7, 9, -48, 34 },
			["Kiirbylølz|thunderstrike"] = { 7, 7, 5, 1211 },
			["Skillexe|thunderstrike"] = { 7, 7, -12, 1202 },
			["Monstr|thunderstrike"] = { 11, 2, 43, 1071 },
			["Bananagram|spineshatter"] = { 7, 4, 34, 1137 },
			["Cyklarn|spineshatter"] = { 7, 4, 14, 82 },
			["Forksache|spineshatter"] = { 6, 5, 22, 1161 },
			["Greåzy|spineshatter"] = { 7, 4, 49, 1365 },
			["Jaguár|spineshatter"] = { 7, 4, 31, 1136 },
			["Kugellblitz|spineshatter"] = { 5, 6, -16, 90 },
			["Nennx|spineshatter"] = { 6, 5, 20, 1160 },
			["Nosoxx|thunderstrike"] = { 4, 7, -45, 1153 },
			["Sonickan|thunderstrike"] = { 6, 5, -2, 1272 },
			["Thanora|spineshatter"] = { 7, 4, -8, 82 },
			["Zizzap|spineshatter"] = { 7, 4, 23, 1364 },
			["Öt|spineshatter"] = { 5, 5, -22, 1367 },
			["Quernx|spineshatter"] = { 6, 4, -16, 1145 },
			["Stupidänimal|spineshatter"] = { 6, 4, -14, 1144 },
			["Notagainqt|spineshatter"] = { 5, 4, -22, 1372 },
			["Nutcracky|spineshatter"] = { 4, 4, 40, 25 },
			["Qusy|spineshatter"] = { 4, 4, -33, 1065 },
			["Tchiin|thunderstrike"] = { 2, 6, -72, 1222 },
			["Nimmsi|thunderstrike"] = { 4, 3, 37, 49 },
			["Phukkhislife|thunderstrike"] = { 4, 3, 41, 49 },
			["Flindy|spineshatter"] = { 1, 5, -85, 1065 },
			["Empted|thunderstrike"] = { 0, 5, -36, 134 },
			["Haxal|thunderstrike"] = { 0, 5, -44, 141 },
			["Malté|spineshatter"] = { 4, 1, -5, 1245 },
			["Qpidq|spineshatter"] = { 4, 1, 60, 1380 },
			["Venthyr|spineshatter"] = { 3, 2, -19, 56 },
			["Exehnp|spineshatter"] = { 4, 0, 21, 137 },
			["Imgæy|spineshatter"] = { 3, 1, 8, 1129 },
			["Lotorx|spineshatter"] = { 4, 0, 28, 137 },
			["Minpoggers|spineshatter"] = { 1, 3, -39, 56 },
			["Primár|spineshatter"] = { 3, 1, 10, 1129 },
			["Guzimir|spineshatter"] = { 3, 0, 19, 1296 },
			["Proxvostix|spineshatter"] = { 3, 0, 14, 1296 },
			["Psychapeute|spineshatter"] = { 2, 1, -21, 26 },
			["Saumagén|spineshatter"] = { 3, 0, 40, 128 },
			["Zeby|spineshatter"] = { 2, 1, -17, 26 },
			["Instantv|spineshatter"] = { 1, 0, 6, 1144 },
			["Spartanv|spineshatter"] = { 1, 0, 5, 1065 },
		},
	},
}

