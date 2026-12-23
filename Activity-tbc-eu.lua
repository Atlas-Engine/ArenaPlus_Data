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
	built = 1798059563,
	builtText = "2026-12-23 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Enlightmee|spineshatter"] = { 5, 2, -40, 44 },
			["Clivv|spineshatter"] = { 1, 0, 10, 44 },
			["Daisyqt|spineshatter"] = { 1, 0, 10, 44 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Xiaohong|spineshatter"] = { 9, 2, 28, 62 },
			["Izabelyrg|spineshatter"] = { 6, 2, 9, 61 },
			["Enlightmee|spineshatter"] = { 5, 2, -40, 44 },
			["Mblol|spineshatter"] = { 3, 0, 11, 114 },
			["Clivv|spineshatter"] = { 1, 0, 10, 44 },
			["Daisyqt|spineshatter"] = { 1, 0, 10, 44 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Xiaohong|spineshatter"] = { 9, 2, 28, 62 },
			["Izabelyrg|spineshatter"] = { 6, 2, 9, 61 },
			["Enlightmee|spineshatter"] = { 5, 2, -40, 44 },
			["Azeii|spineshatter"] = { 4, 1, -3, 224 },
			["Dapqueue|spineshatter"] = { 4, 0, 15, 224 },
			["Myrtilles|spineshatter"] = { 4, 0, 7, 224 },
			["Mblol|spineshatter"] = { 3, 0, 11, 114 },
			["Clivv|spineshatter"] = { 1, 0, 10, 44 },
			["Daisyqt|spineshatter"] = { 1, 0, 10, 44 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Xiaohong|spineshatter"] = { 9, 2, 28, 62 },
			["Izabelyrg|spineshatter"] = { 6, 2, 9, 61 },
			["Enlightmee|spineshatter"] = { 5, 2, -40, 44 },
			["Azeii|spineshatter"] = { 4, 1, -3, 224 },
			["Dapqueue|spineshatter"] = { 4, 0, 15, 224 },
			["Myrtilles|spineshatter"] = { 4, 0, 7, 224 },
			["Mblol|spineshatter"] = { 3, 0, 11, 114 },
			["Bratly|spineshatter"] = { 0, 1, -22, 404 },
			["Clivv|spineshatter"] = { 1, 0, 10, 44 },
			["Daisyqt|spineshatter"] = { 1, 0, 10, 44 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 20, 28, -65, 44 },
			["Daisyqt|spineshatter"] = { 20, 28, -65, 44 },
			["Firles|spineshatter"] = { 13, 10, -18, 1254 },
			["Lôlgroundit|spineshatter"] = { 13, 10, 46, 1255 },
			["Mblol|spineshatter"] = { 17, 5, 80, 114 },
			["Psychapeute|spineshatter"] = { 14, 7, 12, 1357 },
			["Ttsxx|spineshatter"] = { 14, 7, 45, 1363 },
			["Guzimir|spineshatter"] = { 14, 5, 14, 1184 },
			["Zeby|spineshatter"] = { 11, 8, -115, 1375 },
			["Brubru|spineshatter"] = { 11, 5, 121, 1326 },
			["Druidcoachxx|spineshatter"] = { 11, 5, 8, 1338 },
			["Izabelyrg|spineshatter"] = { 9, 6, -5, 61 },
			["Kugellblitz|spineshatter"] = { 7, 8, -53, 1356 },
			["Qusy|spineshatter"] = { 7, 8, -106, 1364 },
			["Annoncelight|spineshatter"] = { 7, 6, -7, 1339 },
			["Ddrop|spineshatter"] = { 6, 7, -29, 1407 },
			["Zizzap|spineshatter"] = { 7, 6, 57, 1339 },
			["Nosoxx|thunderstrike"] = { 5, 6, 6, 1399 },
			["Sonickan|thunderstrike"] = { 5, 6, 28, 1367 },
			["Träkniv|spineshatter"] = { 7, 4, 8, 1305 },
			["Xiaohong|spineshatter"] = { 9, 2, 28, 62 },
			["Daddybeast|spineshatter"] = { 9, 1, 87, 1275 },
			["Diddyfangirl|spineshatter"] = { 4, 6, -43, 1305 },
			["Drschussmann|spineshatter"] = { 4, 6, -30, 1305 },
			["Feliciaqt|spineshatter"] = { 3, 7, -18, 1418 },
			["Moscuerta|spineshatter"] = { 9, 1, 69, 1276 },
			["Sákuråßurst|spineshatter"] = { 7, 3, 10, 1255 },
			["Shadowteenx|spineshatter"] = { 3, 7, -51, 1305 },
			["Elumge|spineshatter"] = { 3, 5, -52, 1261 },
			["Intent|spineshatter"] = { 3, 5, -41, 1261 },
			["Bananagram|spineshatter"] = { 4, 3, 25, 1431 },
			["Enlightmee|spineshatter"] = { 5, 2, -40, 44 },
			["Forksache|spineshatter"] = { 6, 1, 66, 1411 },
			["Iogaila|spineshatter"] = { 3, 4, -21, 1438 },
			["Nennx|spineshatter"] = { 6, 1, 65, 1411 },
			["Queterror|spineshatter"] = { 3, 4, 18, 1305 },
			["Syztem|spineshatter"] = { 4, 3, -11, 1430 },
			["Azeii|spineshatter"] = { 4, 1, -3, 224 },
			["Dapqueue|spineshatter"] = { 4, 0, 15, 224 },
			["Myrtilles|spineshatter"] = { 4, 0, 7, 224 },
			["Sprö|spineshatter"] = { 3, 0, 37, 1305 },
			["ßéstcømp|spineshatter"] = { 3, 0, 34, 1305 },
			["Bratly|spineshatter"] = { 0, 1, -22, 404 },
		},
		[2] = {
			["Öt|spineshatter"] = { 3, 1, 1, 1305 },
			["ßéstcømp|spineshatter"] = { 3, 1, -12, 1305 },
			["Vemma|spineshatter"] = { 1, 0, 6, 1431 },
		},
		[3] = {
			["Carapíls|spineshatter"] = { 9, 1, -18, 1326 },
			["Deadhost|spineshatter"] = { 9, 1, 37, 1327 },
			["Ispøved|spineshatter"] = { 9, 1, 8, 1322 },
			["ßéstcømp|spineshatter"] = { 7, 3, -49, 1303 },
			["Brubru|spineshatter"] = { 2, 2, -26, 1172 },
			["Dbeast|spineshatter"] = { 2, 2, -27, 1301 },
		},
	},
}

