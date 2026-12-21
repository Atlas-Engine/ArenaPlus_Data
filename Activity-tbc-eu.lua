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
	built = 1797883168,
	builtText = "2026-12-21 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Xiaohong|spineshatter"] = { 10, 9, -17, 57 },
			["Sonickan|thunderstrike"] = { 6, 5, -2, 12 },
			["Guzimir|spineshatter"] = { 3, 0, 19, 36 },
			["Proxvostix|spineshatter"] = { 3, 0, 14, 36 },
			["Ellilol|thunderstrike"] = { 0, 2, -31, 49 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Xiaohong|spineshatter"] = { 10, 9, -17, 57 },
			["Greåzy|spineshatter"] = { 7, 4, 49, 105 },
			["Sonickan|thunderstrike"] = { 6, 5, -2, 12 },
			["Zizzap|spineshatter"] = { 7, 4, 23, 104 },
			["Öt|spineshatter"] = { 5, 5, -22, 108 },
			["Notagainqt|spineshatter"] = { 5, 4, -22, 112 },
			["Thadoraa|spineshatter"] = { 3, 6, -22, 117 },
			["Givilsleg|thunderstrike"] = { 4, 4, -22, 84 },
			["Qpidq|spineshatter"] = { 4, 1, 60, 121 },
			["Ellilol|thunderstrike"] = { 0, 3, -45, 49 },
			["Guzimir|spineshatter"] = { 3, 0, 19, 36 },
			["Mblol|spineshatter"] = { 2, 1, -9, 165 },
			["Proxvostix|spineshatter"] = { 3, 0, 14, 36 },
			["Shadøwsfall|thunderstrike"] = { 0, 3, -45, 68 },
			["Syztem|spineshatter"] = { 3, 0, 12, 87 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Xiaohong|spineshatter"] = { 10, 9, -17, 57 },
			["Greåzy|spineshatter"] = { 7, 4, 49, 105 },
			["Sonickan|thunderstrike"] = { 6, 5, -2, 12 },
			["Zizzap|spineshatter"] = { 7, 4, 23, 104 },
			["Öt|spineshatter"] = { 5, 5, -22, 108 },
			["Notagainqt|spineshatter"] = { 5, 4, -22, 112 },
			["Thadoraa|spineshatter"] = { 3, 6, -22, 117 },
			["Givilsleg|thunderstrike"] = { 4, 4, -22, 84 },
			["Mblol|spineshatter"] = { 2, 5, -41, 165 },
			["Qpidq|spineshatter"] = { 4, 1, 60, 121 },
			["Neepz|spineshatter"] = { 4, 0, 18, 267 },
			["Tbchypè|spineshatter"] = { 4, 0, 15, 267 },
			["Ellilol|thunderstrike"] = { 0, 3, -45, 49 },
			["Guzimir|spineshatter"] = { 3, 0, 19, 36 },
			["Proxvostix|spineshatter"] = { 3, 0, 14, 36 },
			["Shadøwsfall|thunderstrike"] = { 0, 3, -45, 68 },
			["Syztem|spineshatter"] = { 3, 0, 12, 87 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Xiaohong|spineshatter"] = { 10, 9, -17, 57 },
			["Greåzy|spineshatter"] = { 7, 4, 49, 105 },
			["Sonickan|thunderstrike"] = { 6, 5, -2, 12 },
			["Zizzap|spineshatter"] = { 7, 4, 23, 104 },
			["Öt|spineshatter"] = { 5, 5, -22, 108 },
			["Notagainqt|spineshatter"] = { 5, 4, -22, 112 },
			["Thadoraa|spineshatter"] = { 3, 6, -22, 117 },
			["Givilsleg|thunderstrike"] = { 4, 4, -22, 84 },
			["Mblol|spineshatter"] = { 2, 5, -41, 165 },
			["Qpidq|spineshatter"] = { 4, 1, 60, 121 },
			["Neepz|spineshatter"] = { 4, 0, 18, 267 },
			["Tbchypè|spineshatter"] = { 4, 0, 15, 267 },
			["Ellilol|thunderstrike"] = { 0, 3, -45, 49 },
			["Guzimir|spineshatter"] = { 3, 0, 19, 36 },
			["Proxvostix|spineshatter"] = { 3, 0, 14, 36 },
			["Shadøwsfall|thunderstrike"] = { 0, 3, -45, 68 },
			["Syztem|spineshatter"] = { 3, 0, 12, 87 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 31, 27, 0, 1179 },
			["Daisyqt|spineshatter"] = { 31, 27, 0, 1183 },
			["Orcabrina|spineshatter"] = { 27, 24, 32, 1198 },
			["Sustanøn|spineshatter"] = { 27, 24, 32, 1173 },
			["Sonickan|thunderstrike"] = { 12, 20, -98, 12 },
			["Corness|thunderstrike"] = { 14, 12, 15, 1344 },
			["Grimroll|thunderstrike"] = { 14, 12, 76, 1262 },
			["Dapqueue|spineshatter"] = { 9, 13, -23, 1425 },
			["Dominus|spineshatter"] = { 9, 13, -33, 1425 },
			["Xiaohong|spineshatter"] = { 10, 9, -17, 57 },
			["Пиноккио|anniversary"] = { 10, 8, -47, 1308 },
			["Сократ|anniversary"] = { 10, 8, -47, 1320 },
			["Desm|spineshatter"] = { 11, 2, 70, 1339 },
			["Mashylya|spineshatter"] = { 11, 2, 103, 1338 },
			["Nosoxx|thunderstrike"] = { 7, 6, 25, 1428 },
			["Greåzy|spineshatter"] = { 7, 4, 49, 105 },
			["Mblol|spineshatter"] = { 4, 7, -55, 165 },
			["Schurkelade|spineshatter"] = { 5, 6, -106, 1303 },
			["Zizzap|spineshatter"] = { 7, 4, 23, 104 },
			["Imgæy|spineshatter"] = { 8, 2, 48, 1245 },
			["Öt|spineshatter"] = { 5, 5, -22, 108 },
			["Primár|spineshatter"] = { 8, 2, 55, 1245 },
			["Notagainqt|spineshatter"] = { 5, 4, -22, 112 },
			["Thadoraa|spineshatter"] = { 3, 6, -22, 117 },
			["Givilsleg|thunderstrike"] = { 4, 4, -22, 84 },
			["Tbchypè|spineshatter"] = { 6, 2, -16, 267 },
			["Egirlshealer|spineshatter"] = { 3, 4, -17, 1338 },
			["Gangstuh|spineshatter"] = { 3, 4, -17, 1339 },
			["Qpidq|spineshatter"] = { 4, 1, 60, 121 },
			["Neepz|spineshatter"] = { 4, 0, 18, 267 },
			["Ellilol|thunderstrike"] = { 0, 3, -45, 49 },
			["Guzimir|spineshatter"] = { 3, 0, 19, 36 },
			["Proxvostix|spineshatter"] = { 3, 0, 14, 36 },
			["Shadøwsfall|thunderstrike"] = { 0, 3, -45, 68 },
			["Syztem|spineshatter"] = { 3, 0, 12, 87 },
			["Brubru|spineshatter"] = { 0, 2, -20, 1212 },
			["Lolish|spineshatter"] = { 1, 1, 3, 1425 },
			["Mercatore|spineshatter"] = { 0, 2, -22, 1417 },
			["Monstertilin|thunderstrike"] = { 2, 0, 22, 1425 },
			["Koeter|spineshatter"] = { 1, 0, 8, 1302 },
			["Tamár|spineshatter"] = { 1, 0, 9, 1302 },
		},
	},
}

