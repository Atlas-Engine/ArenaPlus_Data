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
	built = 1798120759,
	builtText = "2026-12-24 08:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Kugellblitz|spineshatter"] = { 1, 2, -17, 704 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 14, 6, 87, 884 },
			["Enlightmee|spineshatter"] = { 13, 6, -54, 991 },
			["Clivv|spineshatter"] = { 9, 9, 6, 947 },
			["Daisyqt|spineshatter"] = { 9, 9, 6, 937 },
			["Psychapeute|spineshatter"] = { 9, 6, -101, 944 },
			["Quzy|spineshatter"] = { 9, 6, -54, 942 },
			["Meramoon|spineshatter"] = { 7, 4, -18, 962 },
			["Tomatohead|spineshatter"] = { 7, 4, -16, 961 },
			["Xiaohong|spineshatter"] = { 9, 2, 28, 1081 },
			["Krombopulos|spineshatter"] = { 4, 6, -56, 976 },
			["Qusy|spineshatter"] = { 4, 6, -6, 976 },
			["Ilovejade|spineshatter"] = { 4, 4, -62, 965 },
			["Invinciblexx|spineshatter"] = { 4, 4, -62, 963 },
			["Azeii|spineshatter"] = { 4, 1, -3, 1244 },
			["Dapqueue|spineshatter"] = { 4, 0, 15, 1244 },
			["Kugellblitz|spineshatter"] = { 2, 2, -14, 704 },
			["Myrtilles|spineshatter"] = { 4, 0, 7, 1244 },
			["Reasonicus|spineshatter"] = { 2, 2, -39, 857 },
			["Mblol|spineshatter"] = { 3, 0, 11, 1134 },
			["Bratly|spineshatter"] = { 0, 1, -22, 1424 },
		},
	},
}

