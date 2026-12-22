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
	built = 1797955157,
	builtText = "2026-12-22 10:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Cyklarn|spineshatter"] = { 6, 3, 15, 22 },
			["Thanora|spineshatter"] = { 6, 1, 13, 22 },
			["Kugellblitz|spineshatter"] = { 1, 2, -5, 30 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Cyklarn|spineshatter"] = { 7, 4, 14, 22 },
			["Thanora|spineshatter"] = { 7, 4, -8, 22 },
			["Empted|thunderstrike"] = { 0, 5, -36, 74 },
			["Haxal|thunderstrike"] = { 0, 5, -44, 81 },
			["Exehnp|spineshatter"] = { 4, 0, 21, 77 },
			["Lotorx|spineshatter"] = { 4, 0, 28, 77 },
			["Kugellblitz|spineshatter"] = { 1, 2, -5, 30 },
			["Saumagén|spineshatter"] = { 3, 0, 40, 69 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Cyklarn|spineshatter"] = { 7, 4, 14, 22 },
			["Thanora|spineshatter"] = { 7, 4, -8, 22 },
			["Empted|thunderstrike"] = { 0, 5, -36, 74 },
			["Haxal|thunderstrike"] = { 0, 5, -44, 81 },
			["Exehnp|spineshatter"] = { 4, 0, 21, 77 },
			["Lotorx|spineshatter"] = { 4, 0, 28, 77 },
			["Kugellblitz|spineshatter"] = { 1, 2, -5, 30 },
			["Saumagén|spineshatter"] = { 3, 0, 40, 69 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Cyklarn|spineshatter"] = { 7, 4, 14, 22 },
			["Thanora|spineshatter"] = { 7, 4, -8, 22 },
			["Empted|thunderstrike"] = { 0, 5, -36, 74 },
			["Haxal|thunderstrike"] = { 0, 5, -44, 81 },
			["Exehnp|spineshatter"] = { 4, 0, 21, 77 },
			["Lotorx|spineshatter"] = { 4, 0, 28, 77 },
			["Kugellblitz|spineshatter"] = { 1, 2, -5, 30 },
			["Saumagén|spineshatter"] = { 3, 0, 40, 69 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 15, 12, 6, 1187 },
			["Skullords|spineshatter"] = { 15, 12, 78, 1130 },
			["Ellilol|thunderstrike"] = { 10, 15, -62, 1082 },
			["Shadøwsfall|thunderstrike"] = { 10, 15, -62, 1085 },
			["Mblol|spineshatter"] = { 11, 10, -32, 1185 },
			["Xiaohong|spineshatter"] = { 10, 9, -17, 1257 },
			["Koeter|spineshatter"] = { 14, 4, 40, 1096 },
			["Tamár|spineshatter"] = { 14, 4, 43, 1094 },
			["Thadoraa|spineshatter"] = { 8, 9, -6, 1200 },
			["Kiirbylølz|thunderstrike"] = { 7, 7, 5, 1151 },
			["Skillexe|thunderstrike"] = { 7, 7, -12, 1142 },
			["Monstr|thunderstrike"] = { 11, 2, 43, 1011 },
			["Bananagram|spineshatter"] = { 7, 4, 34, 1077 },
			["Cyklarn|spineshatter"] = { 7, 4, 14, 22 },
			["Forksache|spineshatter"] = { 6, 5, 22, 1101 },
			["Greåzy|spineshatter"] = { 7, 4, 49, 1305 },
			["Jaguár|spineshatter"] = { 7, 4, 31, 1076 },
			["Kugellblitz|spineshatter"] = { 5, 6, -16, 30 },
			["Nennx|spineshatter"] = { 6, 5, 20, 1100 },
			["Nosoxx|thunderstrike"] = { 4, 7, -45, 1093 },
			["Sonickan|thunderstrike"] = { 6, 5, -2, 1212 },
			["Thanora|spineshatter"] = { 7, 4, -8, 22 },
			["Zizzap|spineshatter"] = { 7, 4, 23, 1304 },
			["Öt|spineshatter"] = { 5, 5, -22, 1308 },
			["Quernx|spineshatter"] = { 6, 4, -16, 1085 },
			["Stupidänimal|spineshatter"] = { 6, 4, -14, 1084 },
			["Notagainqt|spineshatter"] = { 5, 4, -22, 1312 },
			["Qusy|spineshatter"] = { 4, 4, -33, 1005 },
			["Tchiin|thunderstrike"] = { 2, 6, -72, 1162 },
			["Flindy|spineshatter"] = { 1, 5, -85, 1005 },
			["Empted|thunderstrike"] = { 0, 5, -36, 74 },
			["Haxal|thunderstrike"] = { 0, 5, -44, 81 },
			["Malté|spineshatter"] = { 4, 1, -5, 1185 },
			["Qpidq|spineshatter"] = { 4, 1, 60, 1320 },
			["Exehnp|spineshatter"] = { 4, 0, 21, 77 },
			["Imgæy|spineshatter"] = { 3, 1, 8, 1069 },
			["Lotorx|spineshatter"] = { 4, 0, 28, 77 },
			["Primár|spineshatter"] = { 3, 1, 10, 1069 },
			["Guzimir|spineshatter"] = { 3, 0, 19, 1236 },
			["Proxvostix|spineshatter"] = { 3, 0, 14, 1236 },
			["Saumagén|spineshatter"] = { 3, 0, 40, 69 },
			["Syztem|spineshatter"] = { 3, 0, 12, 1286 },
			["Instantv|spineshatter"] = { 1, 0, 6, 1084 },
			["Spartanv|spineshatter"] = { 1, 0, 5, 1005 },
		},
	},
}

