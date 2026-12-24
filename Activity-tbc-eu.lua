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
	built = 1798142361,
	builtText = "2026-12-24 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Hanmeimei|spineshatter"] = { 4, 0, 16, 107 },
			["Trongodx|spineshatter"] = { 4, 0, 16, 110 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Hanmeimei|spineshatter"] = { 4, 0, 16, 107 },
			["Trongodx|spineshatter"] = { 4, 0, 16, 110 },
			["Kugellblitz|spineshatter"] = { 1, 0, 6, 192 },
			["Nutcracky|spineshatter"] = { 1, 0, 4, 193 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Hanmeimei|spineshatter"] = { 4, 0, 16, 107 },
			["Trongodx|spineshatter"] = { 4, 0, 16, 110 },
			["Kugellblitz|spineshatter"] = { 1, 0, 6, 192 },
			["Nutcracky|spineshatter"] = { 1, 0, 4, 193 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Enlightmee|spineshatter"] = { 13, 6, -54, 1351 },
			["Clivv|spineshatter"] = { 9, 9, 6, 1307 },
			["Daisyqt|spineshatter"] = { 9, 9, 6, 1297 },
			["Psychapeute|spineshatter"] = { 9, 6, -101, 1304 },
			["Quzy|spineshatter"] = { 9, 6, -54, 1302 },
			["Izabelyrg|spineshatter"] = { 8, 4, 78, 1244 },
			["Meramoon|spineshatter"] = { 7, 4, -18, 1322 },
			["Tomatohead|spineshatter"] = { 7, 4, -16, 1321 },
			["Krombopulos|spineshatter"] = { 4, 6, -56, 1336 },
			["Qusy|spineshatter"] = { 4, 6, -6, 1336 },
			["Ilovejade|spineshatter"] = { 4, 4, -62, 1325 },
			["Invinciblexx|spineshatter"] = { 4, 4, -62, 1323 },
			["Kugellblitz|spineshatter"] = { 3, 2, -8, 192 },
			["Hanmeimei|spineshatter"] = { 4, 0, 16, 107 },
			["Reasonicus|spineshatter"] = { 2, 2, -39, 1217 },
			["Trongodx|spineshatter"] = { 4, 0, 16, 110 },
			["Nutcracky|spineshatter"] = { 1, 0, 4, 193 },
		},
	},
}

