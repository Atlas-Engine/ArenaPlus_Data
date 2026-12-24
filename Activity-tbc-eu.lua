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
	built = 1798131559,
	builtText = "2026-12-24 11:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Kugellblitz|spineshatter"] = { 1, 0, 6, 12 },
			["Nutcracky|spineshatter"] = { 1, 0, 4, 13 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Kugellblitz|spineshatter"] = { 1, 0, 6, 12 },
			["Nutcracky|spineshatter"] = { 1, 0, 4, 13 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Kugellblitz|spineshatter"] = { 1, 0, 6, 12 },
			["Nutcracky|spineshatter"] = { 1, 0, 4, 13 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Kugellblitz|spineshatter"] = { 1, 0, 6, 12 },
			["Nutcracky|spineshatter"] = { 1, 0, 4, 13 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 14, 6, 87, 1064 },
			["Enlightmee|spineshatter"] = { 13, 6, -54, 1171 },
			["Clivv|spineshatter"] = { 9, 9, 6, 1127 },
			["Daisyqt|spineshatter"] = { 9, 9, 6, 1117 },
			["Psychapeute|spineshatter"] = { 9, 6, -101, 1124 },
			["Quzy|spineshatter"] = { 9, 6, -54, 1122 },
			["Meramoon|spineshatter"] = { 7, 4, -18, 1142 },
			["Tomatohead|spineshatter"] = { 7, 4, -16, 1141 },
			["Xiaohong|spineshatter"] = { 9, 2, 28, 1261 },
			["Krombopulos|spineshatter"] = { 4, 6, -56, 1156 },
			["Qusy|spineshatter"] = { 4, 6, -6, 1156 },
			["Ilovejade|spineshatter"] = { 4, 4, -62, 1145 },
			["Invinciblexx|spineshatter"] = { 4, 4, -62, 1143 },
			["Azeii|spineshatter"] = { 4, 1, -3, 1424 },
			["Kugellblitz|spineshatter"] = { 3, 2, -8, 12 },
			["Myrtilles|spineshatter"] = { 4, 0, 7, 1424 },
			["Reasonicus|spineshatter"] = { 2, 2, -39, 1037 },
			["Mblol|spineshatter"] = { 3, 0, 11, 1314 },
			["Dapqueue|spineshatter"] = { 1, 0, 9, 1424 },
			["Nutcracky|spineshatter"] = { 1, 0, 4, 13 },
		},
	},
}

