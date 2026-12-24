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
	built = 1798135156,
	builtText = "2026-12-24 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Kugellblitz|spineshatter"] = { 1, 0, 6, 72 },
			["Nutcracky|spineshatter"] = { 1, 0, 4, 73 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Kugellblitz|spineshatter"] = { 1, 0, 6, 72 },
			["Nutcracky|spineshatter"] = { 1, 0, 4, 73 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Kugellblitz|spineshatter"] = { 1, 0, 6, 72 },
			["Nutcracky|spineshatter"] = { 1, 0, 4, 73 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 14, 6, 87, 1124 },
			["Enlightmee|spineshatter"] = { 13, 6, -54, 1231 },
			["Clivv|spineshatter"] = { 9, 9, 6, 1187 },
			["Daisyqt|spineshatter"] = { 9, 9, 6, 1177 },
			["Psychapeute|spineshatter"] = { 9, 6, -101, 1184 },
			["Quzy|spineshatter"] = { 9, 6, -54, 1182 },
			["Meramoon|spineshatter"] = { 7, 4, -18, 1202 },
			["Tomatohead|spineshatter"] = { 7, 4, -16, 1201 },
			["Xiaohong|spineshatter"] = { 9, 2, 28, 1321 },
			["Krombopulos|spineshatter"] = { 4, 6, -56, 1216 },
			["Qusy|spineshatter"] = { 4, 6, -6, 1216 },
			["Ilovejade|spineshatter"] = { 4, 4, -62, 1205 },
			["Invinciblexx|spineshatter"] = { 4, 4, -62, 1203 },
			["Kugellblitz|spineshatter"] = { 3, 2, -8, 72 },
			["Reasonicus|spineshatter"] = { 2, 2, -39, 1097 },
			["Mblol|spineshatter"] = { 3, 0, 11, 1374 },
			["Nutcracky|spineshatter"] = { 1, 0, 4, 73 },
		},
	},
}

