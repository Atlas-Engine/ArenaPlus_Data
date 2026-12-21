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
	built = 1797875963,
	builtText = "2026-12-21 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Thadoraa|spineshatter"] = { 2, 5, -19, 45 },
			["Mblol|spineshatter"] = { 2, 1, -9, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 2, 5, -41, 45 },
			["Thadoraa|spineshatter"] = { 2, 5, -19, 45 },
			["Neepz|spineshatter"] = { 4, 0, 18, 147 },
			["Tbchypè|spineshatter"] = { 4, 0, 15, 147 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 2, 5, -41, 45 },
			["Thadoraa|spineshatter"] = { 2, 5, -19, 45 },
			["Neepz|spineshatter"] = { 4, 0, 18, 147 },
			["Tbchypè|spineshatter"] = { 4, 0, 15, 147 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 2, 5, -41, 45 },
			["Thadoraa|spineshatter"] = { 2, 5, -19, 45 },
			["Neepz|spineshatter"] = { 4, 0, 18, 147 },
			["Tbchypè|spineshatter"] = { 4, 0, 15, 147 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 31, 27, 0, 1059 },
			["Daisyqt|spineshatter"] = { 31, 27, 0, 1062 },
			["Orcabrina|spineshatter"] = { 27, 24, 32, 1078 },
			["Sustanøn|spineshatter"] = { 27, 24, 32, 1053 },
			["Corness|thunderstrike"] = { 14, 12, 15, 1224 },
			["Grimroll|thunderstrike"] = { 14, 12, 76, 1142 },
			["Mblol|spineshatter"] = { 14, 10, 4, 45 },
			["Dapqueue|spineshatter"] = { 9, 13, -23, 1305 },
			["Dominus|spineshatter"] = { 9, 13, -33, 1305 },
			["Sonickan|thunderstrike"] = { 6, 15, -96, 1112 },
			["Пиноккио|anniversary"] = { 10, 8, -47, 1188 },
			["Сократ|anniversary"] = { 10, 8, -47, 1200 },
			["Desm|spineshatter"] = { 11, 2, 70, 1219 },
			["Mashylya|spineshatter"] = { 11, 2, 103, 1218 },
			["Nosoxx|thunderstrike"] = { 7, 6, 25, 1308 },
			["Syztem|spineshatter"] = { 10, 3, 24, 1392 },
			["Schurkelade|spineshatter"] = { 5, 6, -106, 1182 },
			["Imgæy|spineshatter"] = { 8, 2, 48, 1125 },
			["Primár|spineshatter"] = { 8, 2, 55, 1125 },
			["Tchiin|thunderstrike"] = { 6, 3, 17, 1367 },
			["Tbchypè|spineshatter"] = { 6, 2, -16, 147 },
			["Egirlshealer|spineshatter"] = { 3, 4, -17, 1218 },
			["Gangstuh|spineshatter"] = { 3, 4, -17, 1219 },
			["Thadoraa|spineshatter"] = { 2, 5, -19, 45 },
			["Brubru|spineshatter"] = { 2, 3, -21, 1092 },
			["Neepz|spineshatter"] = { 4, 0, 18, 147 },
			["Bernadotte|thunderstrike"] = { 2, 0, 23, 1328 },
			["Lolish|spineshatter"] = { 1, 1, 3, 1305 },
			["Mercatore|spineshatter"] = { 0, 2, -22, 1297 },
			["Monstertilin|thunderstrike"] = { 2, 0, 22, 1305 },
			["Givilsleg|thunderstrike"] = { 0, 1, -11, 1433 },
			["Koeter|spineshatter"] = { 1, 0, 8, 1182 },
			["Tamár|spineshatter"] = { 1, 0, 9, 1181 },
		},
	},
}

