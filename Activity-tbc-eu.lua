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
	built = 1798070361,
	builtText = "2026-12-23 06:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 8, 4, 78, 44 },
			["Reasonicus|spineshatter"] = { 2, 2, -39, 17 },
			["Kugellblitz|spineshatter"] = { 1, 0, 3, 44 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 8, 9, -4, 107 },
			["Daisyqt|spineshatter"] = { 8, 9, -4, 97 },
			["Psychapeute|spineshatter"] = { 9, 6, -101, 104 },
			["Quzy|spineshatter"] = { 9, 6, -54, 102 },
			["Enlightmee|spineshatter"] = { 8, 4, -14, 151 },
			["Izabelyrg|spineshatter"] = { 8, 4, 78, 44 },
			["Meramoon|spineshatter"] = { 7, 4, -18, 122 },
			["Tomatohead|spineshatter"] = { 7, 4, -16, 121 },
			["Krombopulos|spineshatter"] = { 4, 6, -56, 136 },
			["Qusy|spineshatter"] = { 4, 6, -6, 136 },
			["Ilovejade|spineshatter"] = { 4, 4, -62, 125 },
			["Invinciblexx|spineshatter"] = { 4, 4, -62, 123 },
			["Reasonicus|spineshatter"] = { 2, 2, -39, 17 },
			["Kugellblitz|spineshatter"] = { 1, 0, 3, 44 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 14, 6, 87, 44 },
			["Enlightmee|spineshatter"] = { 13, 6, -54, 151 },
			["Clivv|spineshatter"] = { 9, 9, 6, 107 },
			["Daisyqt|spineshatter"] = { 9, 9, 6, 97 },
			["Psychapeute|spineshatter"] = { 9, 6, -101, 104 },
			["Quzy|spineshatter"] = { 9, 6, -54, 102 },
			["Meramoon|spineshatter"] = { 7, 4, -18, 122 },
			["Tomatohead|spineshatter"] = { 7, 4, -16, 121 },
			["Xiaohong|spineshatter"] = { 9, 2, 28, 242 },
			["Krombopulos|spineshatter"] = { 4, 6, -56, 136 },
			["Qusy|spineshatter"] = { 4, 6, -6, 136 },
			["Ilovejade|spineshatter"] = { 4, 4, -62, 125 },
			["Invinciblexx|spineshatter"] = { 4, 4, -62, 123 },
			["Reasonicus|spineshatter"] = { 2, 2, -39, 17 },
			["Mblol|spineshatter"] = { 3, 0, 11, 294 },
			["Kugellblitz|spineshatter"] = { 1, 0, 3, 44 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 14, 6, 87, 44 },
			["Enlightmee|spineshatter"] = { 13, 6, -54, 151 },
			["Clivv|spineshatter"] = { 9, 9, 6, 107 },
			["Daisyqt|spineshatter"] = { 9, 9, 6, 97 },
			["Psychapeute|spineshatter"] = { 9, 6, -101, 104 },
			["Quzy|spineshatter"] = { 9, 6, -54, 102 },
			["Meramoon|spineshatter"] = { 7, 4, -18, 122 },
			["Tomatohead|spineshatter"] = { 7, 4, -16, 121 },
			["Xiaohong|spineshatter"] = { 9, 2, 28, 242 },
			["Krombopulos|spineshatter"] = { 4, 6, -56, 136 },
			["Qusy|spineshatter"] = { 4, 6, -6, 136 },
			["Ilovejade|spineshatter"] = { 4, 4, -62, 125 },
			["Invinciblexx|spineshatter"] = { 4, 4, -62, 123 },
			["Azeii|spineshatter"] = { 4, 1, -3, 404 },
			["Dapqueue|spineshatter"] = { 4, 0, 15, 404 },
			["Myrtilles|spineshatter"] = { 4, 0, 7, 404 },
			["Reasonicus|spineshatter"] = { 2, 2, -39, 17 },
			["Mblol|spineshatter"] = { 3, 0, 11, 294 },
			["Bratly|spineshatter"] = { 0, 1, -22, 584 },
			["Kugellblitz|spineshatter"] = { 1, 0, 3, 44 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 17, 20, -26, 107 },
			["Daisyqt|spineshatter"] = { 17, 20, -26, 97 },
			["Mblol|spineshatter"] = { 17, 5, 80, 294 },
			["Izabelyrg|spineshatter"] = { 14, 6, 87, 44 },
			["Enlightmee|spineshatter"] = { 13, 6, -54, 151 },
			["Guzimir|spineshatter"] = { 14, 5, 14, 1364 },
			["Psychapeute|spineshatter"] = { 9, 6, -101, 104 },
			["Quzy|spineshatter"] = { 9, 6, -54, 102 },
			["Meramoon|spineshatter"] = { 7, 4, -18, 122 },
			["Tomatohead|spineshatter"] = { 7, 4, -16, 121 },
			["Xiaohong|spineshatter"] = { 9, 2, 28, 242 },
			["Krombopulos|spineshatter"] = { 4, 6, -56, 136 },
			["Qusy|spineshatter"] = { 4, 6, -6, 136 },
			["Sákuråßurst|spineshatter"] = { 7, 3, 10, 1435 },
			["Ilovejade|spineshatter"] = { 4, 4, -62, 125 },
			["Invinciblexx|spineshatter"] = { 4, 4, -62, 123 },
			["Firles|spineshatter"] = { 3, 3, -9, 1434 },
			["Lôlgroundit|spineshatter"] = { 3, 3, 3, 1435 },
			["Azeii|spineshatter"] = { 4, 1, -3, 404 },
			["Dapqueue|spineshatter"] = { 4, 0, 15, 404 },
			["Myrtilles|spineshatter"] = { 4, 0, 7, 404 },
			["Reasonicus|spineshatter"] = { 2, 2, -39, 17 },
			["Bratly|spineshatter"] = { 0, 1, -22, 584 },
			["Kugellblitz|spineshatter"] = { 1, 0, 3, 44 },
		},
		[3] = {
			["Brubru|spineshatter"] = { 1, 1, -14, 1352 },
		},
	},
}

