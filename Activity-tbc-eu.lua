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
	built = 1798095556,
	builtText = "2026-12-24 01:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Kugellblitz|spineshatter"] = { 1, 2, -17, 284 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 14, 6, 87, 464 },
			["Enlightmee|spineshatter"] = { 13, 6, -54, 571 },
			["Clivv|spineshatter"] = { 9, 9, 6, 527 },
			["Daisyqt|spineshatter"] = { 9, 9, 6, 517 },
			["Psychapeute|spineshatter"] = { 9, 6, -101, 524 },
			["Quzy|spineshatter"] = { 9, 6, -54, 522 },
			["Meramoon|spineshatter"] = { 7, 4, -18, 542 },
			["Tomatohead|spineshatter"] = { 7, 4, -16, 541 },
			["Xiaohong|spineshatter"] = { 9, 2, 28, 661 },
			["Krombopulos|spineshatter"] = { 4, 6, -56, 556 },
			["Qusy|spineshatter"] = { 4, 6, -6, 556 },
			["Ilovejade|spineshatter"] = { 4, 4, -62, 545 },
			["Invinciblexx|spineshatter"] = { 4, 4, -62, 543 },
			["Kugellblitz|spineshatter"] = { 2, 2, -14, 284 },
			["Reasonicus|spineshatter"] = { 2, 2, -39, 437 },
			["Mblol|spineshatter"] = { 3, 0, 11, 714 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 14, 6, 87, 464 },
			["Enlightmee|spineshatter"] = { 13, 6, -54, 571 },
			["Clivv|spineshatter"] = { 9, 9, 6, 527 },
			["Daisyqt|spineshatter"] = { 9, 9, 6, 517 },
			["Psychapeute|spineshatter"] = { 9, 6, -101, 524 },
			["Quzy|spineshatter"] = { 9, 6, -54, 522 },
			["Meramoon|spineshatter"] = { 7, 4, -18, 542 },
			["Tomatohead|spineshatter"] = { 7, 4, -16, 541 },
			["Xiaohong|spineshatter"] = { 9, 2, 28, 661 },
			["Krombopulos|spineshatter"] = { 4, 6, -56, 556 },
			["Qusy|spineshatter"] = { 4, 6, -6, 556 },
			["Ilovejade|spineshatter"] = { 4, 4, -62, 545 },
			["Invinciblexx|spineshatter"] = { 4, 4, -62, 543 },
			["Azeii|spineshatter"] = { 4, 1, -3, 824 },
			["Dapqueue|spineshatter"] = { 4, 0, 15, 824 },
			["Kugellblitz|spineshatter"] = { 2, 2, -14, 284 },
			["Myrtilles|spineshatter"] = { 4, 0, 7, 824 },
			["Reasonicus|spineshatter"] = { 2, 2, -39, 437 },
			["Mblol|spineshatter"] = { 3, 0, 11, 714 },
			["Bratly|spineshatter"] = { 0, 1, -22, 1004 },
		},
	},
}

