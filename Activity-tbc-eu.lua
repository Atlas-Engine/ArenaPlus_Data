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
	built = 1797879558,
	builtText = "2026-12-21 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Greåzy|spineshatter"] = { 7, 4, 49, 45 },
			["Zizzap|spineshatter"] = { 7, 4, 23, 44 },
			["Öt|spineshatter"] = { 5, 5, -22, 48 },
			["Notagainqt|spineshatter"] = { 5, 4, -22, 52 },
			["Givilsleg|thunderstrike"] = { 4, 4, -22, 24 },
			["Syztem|spineshatter"] = { 3, 0, 12, 26 },
			["Thadoraa|spineshatter"] = { 1, 1, -3, 57 },
			["Ellilol|thunderstrike"] = { 0, 1, -14, 25 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Greåzy|spineshatter"] = { 7, 4, 49, 45 },
			["Zizzap|spineshatter"] = { 7, 4, 23, 44 },
			["Öt|spineshatter"] = { 5, 5, -22, 48 },
			["Notagainqt|spineshatter"] = { 5, 4, -22, 52 },
			["Thadoraa|spineshatter"] = { 3, 6, -22, 57 },
			["Givilsleg|thunderstrike"] = { 4, 4, -22, 24 },
			["Mblol|spineshatter"] = { 2, 5, -41, 105 },
			["Qpidq|spineshatter"] = { 4, 1, 60, 61 },
			["Syztem|spineshatter"] = { 3, 0, 12, 26 },
			["Ellilol|thunderstrike"] = { 0, 1, -14, 25 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Greåzy|spineshatter"] = { 7, 4, 49, 45 },
			["Zizzap|spineshatter"] = { 7, 4, 23, 44 },
			["Öt|spineshatter"] = { 5, 5, -22, 48 },
			["Notagainqt|spineshatter"] = { 5, 4, -22, 52 },
			["Thadoraa|spineshatter"] = { 3, 6, -22, 57 },
			["Givilsleg|thunderstrike"] = { 4, 4, -22, 24 },
			["Mblol|spineshatter"] = { 2, 5, -41, 105 },
			["Qpidq|spineshatter"] = { 4, 1, 60, 61 },
			["Neepz|spineshatter"] = { 4, 0, 18, 207 },
			["Tbchypè|spineshatter"] = { 4, 0, 15, 207 },
			["Syztem|spineshatter"] = { 3, 0, 12, 26 },
			["Ellilol|thunderstrike"] = { 0, 1, -14, 25 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Greåzy|spineshatter"] = { 7, 4, 49, 45 },
			["Zizzap|spineshatter"] = { 7, 4, 23, 44 },
			["Öt|spineshatter"] = { 5, 5, -22, 48 },
			["Notagainqt|spineshatter"] = { 5, 4, -22, 52 },
			["Thadoraa|spineshatter"] = { 3, 6, -22, 57 },
			["Givilsleg|thunderstrike"] = { 4, 4, -22, 24 },
			["Mblol|spineshatter"] = { 2, 5, -41, 105 },
			["Qpidq|spineshatter"] = { 4, 1, 60, 61 },
			["Neepz|spineshatter"] = { 4, 0, 18, 207 },
			["Tbchypè|spineshatter"] = { 4, 0, 15, 207 },
			["Syztem|spineshatter"] = { 3, 0, 12, 26 },
			["Ellilol|thunderstrike"] = { 0, 1, -14, 25 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 31, 27, 0, 1119 },
			["Daisyqt|spineshatter"] = { 31, 27, 0, 1122 },
			["Orcabrina|spineshatter"] = { 27, 24, 32, 1138 },
			["Sustanøn|spineshatter"] = { 27, 24, 32, 1112 },
			["Corness|thunderstrike"] = { 14, 12, 15, 1283 },
			["Grimroll|thunderstrike"] = { 14, 12, 76, 1202 },
			["Mblol|spineshatter"] = { 14, 10, 4, 105 },
			["Dapqueue|spineshatter"] = { 9, 13, -23, 1365 },
			["Dominus|spineshatter"] = { 9, 13, -33, 1365 },
			["Sonickan|thunderstrike"] = { 6, 15, -96, 1172 },
			["Пиноккио|anniversary"] = { 10, 8, -47, 1248 },
			["Сократ|anniversary"] = { 10, 8, -47, 1260 },
			["Desm|spineshatter"] = { 11, 2, 70, 1279 },
			["Mashylya|spineshatter"] = { 11, 2, 103, 1278 },
			["Nosoxx|thunderstrike"] = { 7, 6, 25, 1368 },
			["Greåzy|spineshatter"] = { 7, 4, 49, 45 },
			["Schurkelade|spineshatter"] = { 5, 6, -106, 1242 },
			["Zizzap|spineshatter"] = { 7, 4, 23, 44 },
			["Imgæy|spineshatter"] = { 8, 2, 48, 1185 },
			["Öt|spineshatter"] = { 5, 5, -22, 48 },
			["Primár|spineshatter"] = { 8, 2, 55, 1185 },
			["Notagainqt|spineshatter"] = { 5, 4, -22, 52 },
			["Tchiin|thunderstrike"] = { 6, 3, 17, 1427 },
			["Thadoraa|spineshatter"] = { 3, 6, -22, 57 },
			["Givilsleg|thunderstrike"] = { 4, 4, -22, 24 },
			["Tbchypè|spineshatter"] = { 6, 2, -16, 207 },
			["Egirlshealer|spineshatter"] = { 3, 4, -17, 1278 },
			["Gangstuh|spineshatter"] = { 3, 4, -17, 1279 },
			["Brubru|spineshatter"] = { 2, 3, -21, 1152 },
			["Qpidq|spineshatter"] = { 4, 1, 60, 61 },
			["Neepz|spineshatter"] = { 4, 0, 18, 207 },
			["Syztem|spineshatter"] = { 3, 0, 12, 26 },
			["Bernadotte|thunderstrike"] = { 2, 0, 23, 1388 },
			["Lolish|spineshatter"] = { 1, 1, 3, 1365 },
			["Mercatore|spineshatter"] = { 0, 2, -22, 1357 },
			["Monstertilin|thunderstrike"] = { 2, 0, 22, 1365 },
			["Ellilol|thunderstrike"] = { 0, 1, -14, 25 },
			["Koeter|spineshatter"] = { 1, 0, 8, 1241 },
			["Tamár|spineshatter"] = { 1, 0, 9, 1241 },
		},
	},
}

