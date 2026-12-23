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
	built = 1798066761,
	builtText = "2026-12-23 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 8, 9, -4, 47 },
			["Daisyqt|spineshatter"] = { 8, 9, -4, 37 },
			["Psychapeute|spineshatter"] = { 9, 6, -101, 44 },
			["Quzy|spineshatter"] = { 9, 6, -54, 42 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Enlightmee|spineshatter"] = { 13, 6, -54, 91 },
			["Clivv|spineshatter"] = { 9, 9, 6, 47 },
			["Daisyqt|spineshatter"] = { 9, 9, 6, 37 },
			["Psychapeute|spineshatter"] = { 9, 6, -101, 44 },
			["Quzy|spineshatter"] = { 9, 6, -54, 42 },
			["Meramoon|spineshatter"] = { 7, 4, -18, 62 },
			["Tomatohead|spineshatter"] = { 7, 4, -16, 61 },
			["Krombopulos|spineshatter"] = { 4, 6, -56, 76 },
			["Qusy|spineshatter"] = { 4, 6, -6, 76 },
			["Ilovejade|spineshatter"] = { 4, 4, -62, 65 },
			["Invinciblexx|spineshatter"] = { 4, 4, -62, 63 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Enlightmee|spineshatter"] = { 13, 6, -54, 91 },
			["Clivv|spineshatter"] = { 9, 9, 6, 47 },
			["Daisyqt|spineshatter"] = { 9, 9, 6, 37 },
			["Psychapeute|spineshatter"] = { 9, 6, -101, 44 },
			["Quzy|spineshatter"] = { 9, 6, -54, 42 },
			["Meramoon|spineshatter"] = { 7, 4, -18, 62 },
			["Tomatohead|spineshatter"] = { 7, 4, -16, 61 },
			["Xiaohong|spineshatter"] = { 9, 2, 28, 182 },
			["Krombopulos|spineshatter"] = { 4, 6, -56, 76 },
			["Qusy|spineshatter"] = { 4, 6, -6, 76 },
			["Ilovejade|spineshatter"] = { 4, 4, -62, 65 },
			["Invinciblexx|spineshatter"] = { 4, 4, -62, 63 },
			["Izabelyrg|spineshatter"] = { 6, 2, 9, 181 },
			["Azeii|spineshatter"] = { 4, 1, -3, 344 },
			["Myrtilles|spineshatter"] = { 4, 0, 7, 344 },
			["Mblol|spineshatter"] = { 3, 0, 11, 234 },
			["Dapqueue|spineshatter"] = { 1, 0, 9, 344 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Enlightmee|spineshatter"] = { 13, 6, -54, 91 },
			["Clivv|spineshatter"] = { 9, 9, 6, 47 },
			["Daisyqt|spineshatter"] = { 9, 9, 6, 37 },
			["Psychapeute|spineshatter"] = { 9, 6, -101, 44 },
			["Quzy|spineshatter"] = { 9, 6, -54, 42 },
			["Meramoon|spineshatter"] = { 7, 4, -18, 62 },
			["Tomatohead|spineshatter"] = { 7, 4, -16, 61 },
			["Xiaohong|spineshatter"] = { 9, 2, 28, 182 },
			["Krombopulos|spineshatter"] = { 4, 6, -56, 76 },
			["Qusy|spineshatter"] = { 4, 6, -6, 76 },
			["Ilovejade|spineshatter"] = { 4, 4, -62, 65 },
			["Invinciblexx|spineshatter"] = { 4, 4, -62, 63 },
			["Izabelyrg|spineshatter"] = { 6, 2, 9, 181 },
			["Azeii|spineshatter"] = { 4, 1, -3, 344 },
			["Dapqueue|spineshatter"] = { 4, 0, 15, 344 },
			["Myrtilles|spineshatter"] = { 4, 0, 7, 344 },
			["Mblol|spineshatter"] = { 3, 0, 11, 234 },
			["Bratly|spineshatter"] = { 0, 1, -22, 524 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 28, 37, -69, 47 },
			["Daisyqt|spineshatter"] = { 21, 27, -84, 37 },
			["Firles|spineshatter"] = { 13, 10, -18, 1374 },
			["Lôlgroundit|spineshatter"] = { 13, 10, 46, 1375 },
			["Mblol|spineshatter"] = { 17, 5, 80, 234 },
			["Enlightmee|spineshatter"] = { 13, 6, -54, 91 },
			["Guzimir|spineshatter"] = { 14, 5, 14, 1304 },
			["Psychapeute|spineshatter"] = { 9, 6, -101, 44 },
			["Quzy|spineshatter"] = { 9, 6, -54, 42 },
			["Meramoon|spineshatter"] = { 7, 4, -18, 62 },
			["Tomatohead|spineshatter"] = { 7, 4, -16, 61 },
			["Träkniv|spineshatter"] = { 7, 4, 8, 1425 },
			["Xiaohong|spineshatter"] = { 9, 2, 28, 182 },
			["Daddybeast|spineshatter"] = { 9, 1, 87, 1395 },
			["Diddyfangirl|spineshatter"] = { 4, 6, -43, 1425 },
			["Drschussmann|spineshatter"] = { 4, 6, -30, 1425 },
			["Krombopulos|spineshatter"] = { 4, 6, -56, 76 },
			["Moscuerta|spineshatter"] = { 9, 1, 69, 1395 },
			["Qusy|spineshatter"] = { 4, 6, -6, 76 },
			["Sákuråßurst|spineshatter"] = { 7, 3, 10, 1375 },
			["Shadowteenx|spineshatter"] = { 3, 7, -51, 1425 },
			["Elumge|spineshatter"] = { 3, 5, -52, 1381 },
			["Ilovejade|spineshatter"] = { 4, 4, -62, 65 },
			["Intent|spineshatter"] = { 3, 5, -41, 1381 },
			["Invinciblexx|spineshatter"] = { 4, 4, -62, 63 },
			["Izabelyrg|spineshatter"] = { 6, 2, 9, 181 },
			["Queterror|spineshatter"] = { 3, 4, 18, 1425 },
			["Azeii|spineshatter"] = { 4, 1, -3, 344 },
			["Dapqueue|spineshatter"] = { 4, 0, 15, 344 },
			["Myrtilles|spineshatter"] = { 4, 0, 7, 344 },
			["Sprö|spineshatter"] = { 3, 0, 37, 1425 },
			["ßéstcømp|spineshatter"] = { 3, 0, 34, 1425 },
			["Bratly|spineshatter"] = { 0, 1, -22, 524 },
		},
		[2] = {
			["Öt|spineshatter"] = { 3, 1, 1, 1425 },
			["ßéstcømp|spineshatter"] = { 3, 1, -12, 1425 },
		},
		[3] = {
			["ßéstcømp|spineshatter"] = { 7, 3, -49, 1423 },
			["Dbeast|spineshatter"] = { 2, 2, -27, 1421 },
			["Brubru|spineshatter"] = { 1, 1, -14, 1292 },
		},
	},
}

