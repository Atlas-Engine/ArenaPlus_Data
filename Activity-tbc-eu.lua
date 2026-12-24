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
	built = 1798081156,
	builtText = "2026-12-23 09:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Kugellblitz|spineshatter"] = { 1, 2, -17, 44 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Kugellblitz|spineshatter"] = { 1, 2, -17, 44 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 8, 9, -4, 287 },
			["Daisyqt|spineshatter"] = { 8, 9, -4, 277 },
			["Psychapeute|spineshatter"] = { 9, 6, -101, 284 },
			["Quzy|spineshatter"] = { 9, 6, -54, 282 },
			["Enlightmee|spineshatter"] = { 8, 4, -14, 331 },
			["Izabelyrg|spineshatter"] = { 8, 4, 78, 224 },
			["Meramoon|spineshatter"] = { 7, 4, -18, 302 },
			["Tomatohead|spineshatter"] = { 7, 4, -16, 301 },
			["Krombopulos|spineshatter"] = { 4, 6, -56, 316 },
			["Qusy|spineshatter"] = { 4, 6, -6, 316 },
			["Ilovejade|spineshatter"] = { 4, 4, -62, 305 },
			["Invinciblexx|spineshatter"] = { 4, 4, -62, 303 },
			["Kugellblitz|spineshatter"] = { 2, 2, -14, 44 },
			["Reasonicus|spineshatter"] = { 2, 2, -39, 197 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 14, 6, 87, 224 },
			["Enlightmee|spineshatter"] = { 13, 6, -54, 331 },
			["Clivv|spineshatter"] = { 9, 9, 6, 287 },
			["Daisyqt|spineshatter"] = { 9, 9, 6, 277 },
			["Psychapeute|spineshatter"] = { 9, 6, -101, 284 },
			["Quzy|spineshatter"] = { 9, 6, -54, 282 },
			["Meramoon|spineshatter"] = { 7, 4, -18, 302 },
			["Tomatohead|spineshatter"] = { 7, 4, -16, 301 },
			["Xiaohong|spineshatter"] = { 9, 2, 28, 421 },
			["Krombopulos|spineshatter"] = { 4, 6, -56, 316 },
			["Qusy|spineshatter"] = { 4, 6, -6, 316 },
			["Ilovejade|spineshatter"] = { 4, 4, -62, 305 },
			["Invinciblexx|spineshatter"] = { 4, 4, -62, 303 },
			["Azeii|spineshatter"] = { 4, 1, -3, 584 },
			["Dapqueue|spineshatter"] = { 4, 0, 15, 584 },
			["Kugellblitz|spineshatter"] = { 2, 2, -14, 44 },
			["Myrtilles|spineshatter"] = { 4, 0, 7, 584 },
			["Reasonicus|spineshatter"] = { 2, 2, -39, 197 },
			["Mblol|spineshatter"] = { 3, 0, 11, 474 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 14, 6, 87, 224 },
			["Enlightmee|spineshatter"] = { 13, 6, -54, 331 },
			["Clivv|spineshatter"] = { 9, 9, 6, 287 },
			["Daisyqt|spineshatter"] = { 9, 9, 6, 277 },
			["Psychapeute|spineshatter"] = { 9, 6, -101, 284 },
			["Quzy|spineshatter"] = { 9, 6, -54, 282 },
			["Meramoon|spineshatter"] = { 7, 4, -18, 302 },
			["Tomatohead|spineshatter"] = { 7, 4, -16, 301 },
			["Xiaohong|spineshatter"] = { 9, 2, 28, 421 },
			["Krombopulos|spineshatter"] = { 4, 6, -56, 316 },
			["Qusy|spineshatter"] = { 4, 6, -6, 316 },
			["Ilovejade|spineshatter"] = { 4, 4, -62, 305 },
			["Invinciblexx|spineshatter"] = { 4, 4, -62, 303 },
			["Azeii|spineshatter"] = { 4, 1, -3, 584 },
			["Dapqueue|spineshatter"] = { 4, 0, 15, 584 },
			["Kugellblitz|spineshatter"] = { 2, 2, -14, 44 },
			["Myrtilles|spineshatter"] = { 4, 0, 7, 584 },
			["Reasonicus|spineshatter"] = { 2, 2, -39, 197 },
			["Mblol|spineshatter"] = { 3, 0, 11, 474 },
			["Bratly|spineshatter"] = { 0, 1, -22, 764 },
		},
	},
}

