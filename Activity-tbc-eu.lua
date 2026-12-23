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
	built = 1798063158,
	builtText = "2026-12-23 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Enlightmee|spineshatter"] = { 8, 4, -14, 31 },
			["Krombopulos|spineshatter"] = { 4, 6, -56, 16 },
			["Qusy|spineshatter"] = { 4, 6, -6, 16 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Enlightmee|spineshatter"] = { 13, 6, -54, 31 },
			["Xiaohong|spineshatter"] = { 9, 2, 28, 121 },
			["Krombopulos|spineshatter"] = { 4, 6, -56, 16 },
			["Qusy|spineshatter"] = { 4, 6, -6, 16 },
			["Izabelyrg|spineshatter"] = { 6, 2, 9, 121 },
			["Mblol|spineshatter"] = { 3, 0, 11, 174 },
			["Clivv|spineshatter"] = { 1, 0, 10, 104 },
			["Daisyqt|spineshatter"] = { 1, 0, 10, 104 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Enlightmee|spineshatter"] = { 13, 6, -54, 31 },
			["Xiaohong|spineshatter"] = { 9, 2, 28, 121 },
			["Krombopulos|spineshatter"] = { 4, 6, -56, 16 },
			["Qusy|spineshatter"] = { 4, 6, -6, 16 },
			["Izabelyrg|spineshatter"] = { 6, 2, 9, 121 },
			["Azeii|spineshatter"] = { 4, 1, -3, 284 },
			["Dapqueue|spineshatter"] = { 4, 0, 15, 284 },
			["Myrtilles|spineshatter"] = { 4, 0, 7, 284 },
			["Mblol|spineshatter"] = { 3, 0, 11, 174 },
			["Clivv|spineshatter"] = { 1, 0, 10, 104 },
			["Daisyqt|spineshatter"] = { 1, 0, 10, 104 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Enlightmee|spineshatter"] = { 13, 6, -54, 31 },
			["Xiaohong|spineshatter"] = { 9, 2, 28, 121 },
			["Krombopulos|spineshatter"] = { 4, 6, -56, 16 },
			["Qusy|spineshatter"] = { 4, 6, -6, 16 },
			["Izabelyrg|spineshatter"] = { 6, 2, 9, 121 },
			["Azeii|spineshatter"] = { 4, 1, -3, 284 },
			["Dapqueue|spineshatter"] = { 4, 0, 15, 284 },
			["Myrtilles|spineshatter"] = { 4, 0, 7, 284 },
			["Mblol|spineshatter"] = { 3, 0, 11, 174 },
			["Bratly|spineshatter"] = { 0, 1, -22, 464 },
			["Clivv|spineshatter"] = { 1, 0, 10, 104 },
			["Daisyqt|spineshatter"] = { 1, 0, 10, 104 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 20, 28, -65, 104 },
			["Daisyqt|spineshatter"] = { 20, 28, -65, 104 },
			["Firles|spineshatter"] = { 13, 10, -18, 1314 },
			["Lôlgroundit|spineshatter"] = { 13, 10, 46, 1315 },
			["Mblol|spineshatter"] = { 17, 5, 80, 174 },
			["Psychapeute|spineshatter"] = { 14, 7, 12, 1417 },
			["Ttsxx|spineshatter"] = { 14, 7, 45, 1423 },
			["Enlightmee|spineshatter"] = { 13, 6, -54, 31 },
			["Guzimir|spineshatter"] = { 14, 5, 14, 1244 },
			["Zeby|spineshatter"] = { 11, 8, -115, 1435 },
			["Qusy|spineshatter"] = { 8, 9, -57, 16 },
			["Brubru|spineshatter"] = { 11, 5, 121, 1386 },
			["Druidcoachxx|spineshatter"] = { 11, 5, 8, 1398 },
			["Izabelyrg|spineshatter"] = { 9, 6, -5, 121 },
			["Annoncelight|spineshatter"] = { 7, 6, -7, 1399 },
			["Zizzap|spineshatter"] = { 7, 6, 57, 1399 },
			["Sonickan|thunderstrike"] = { 5, 6, 28, 1427 },
			["Träkniv|spineshatter"] = { 7, 4, 8, 1365 },
			["Xiaohong|spineshatter"] = { 9, 2, 28, 121 },
			["Daddybeast|spineshatter"] = { 9, 1, 87, 1335 },
			["Diddyfangirl|spineshatter"] = { 4, 6, -43, 1365 },
			["Drschussmann|spineshatter"] = { 4, 6, -30, 1365 },
			["Krombopulos|spineshatter"] = { 4, 6, -56, 16 },
			["Moscuerta|spineshatter"] = { 9, 1, 69, 1335 },
			["Sákuråßurst|spineshatter"] = { 7, 3, 10, 1315 },
			["Shadowteenx|spineshatter"] = { 3, 7, -51, 1365 },
			["Elumge|spineshatter"] = { 3, 5, -52, 1321 },
			["Intent|spineshatter"] = { 3, 5, -41, 1321 },
			["Queterror|spineshatter"] = { 3, 4, 18, 1365 },
			["Kugellblitz|spineshatter"] = { 3, 3, -25, 1416 },
			["Azeii|spineshatter"] = { 4, 1, -3, 284 },
			["Dapqueue|spineshatter"] = { 4, 0, 15, 284 },
			["Myrtilles|spineshatter"] = { 4, 0, 7, 284 },
			["Sprö|spineshatter"] = { 3, 0, 37, 1365 },
			["ßéstcømp|spineshatter"] = { 3, 0, 34, 1365 },
			["Bratly|spineshatter"] = { 0, 1, -22, 464 },
		},
		[2] = {
			["Öt|spineshatter"] = { 3, 1, 1, 1365 },
			["ßéstcømp|spineshatter"] = { 3, 1, -12, 1365 },
		},
		[3] = {
			["Carapíls|spineshatter"] = { 9, 1, -18, 1386 },
			["Deadhost|spineshatter"] = { 9, 1, 37, 1387 },
			["Ispøved|spineshatter"] = { 9, 1, 8, 1382 },
			["ßéstcømp|spineshatter"] = { 7, 3, -49, 1363 },
			["Brubru|spineshatter"] = { 2, 2, -26, 1232 },
			["Dbeast|spineshatter"] = { 2, 2, -27, 1361 },
		},
	},
}

