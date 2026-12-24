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
	built = 1798145961,
	builtText = "2026-12-24 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Hanmeimei|spineshatter"] = { 4, 0, 16, 167 },
			["Trongodx|spineshatter"] = { 4, 0, 16, 170 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Hanmeimei|spineshatter"] = { 4, 0, 16, 167 },
			["Trongodx|spineshatter"] = { 4, 0, 16, 170 },
			["Kugellblitz|spineshatter"] = { 1, 0, 6, 252 },
			["Nutcracky|spineshatter"] = { 1, 0, 4, 253 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Hanmeimei|spineshatter"] = { 4, 0, 16, 167 },
			["Trongodx|spineshatter"] = { 4, 0, 16, 170 },
			["Kugellblitz|spineshatter"] = { 1, 0, 6, 252 },
			["Nutcracky|spineshatter"] = { 1, 0, 4, 253 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 8, 9, -4, 1367 },
			["Daisyqt|spineshatter"] = { 8, 9, -4, 1357 },
			["Psychapeute|spineshatter"] = { 9, 6, -101, 1364 },
			["Quzy|spineshatter"] = { 9, 6, -54, 1362 },
			["Enlightmee|spineshatter"] = { 8, 4, -14, 1411 },
			["Izabelyrg|spineshatter"] = { 8, 4, 78, 1304 },
			["Meramoon|spineshatter"] = { 7, 4, -18, 1382 },
			["Tomatohead|spineshatter"] = { 7, 4, -16, 1381 },
			["Krombopulos|spineshatter"] = { 4, 6, -56, 1396 },
			["Qusy|spineshatter"] = { 4, 6, -6, 1396 },
			["Ilovejade|spineshatter"] = { 4, 4, -62, 1385 },
			["Invinciblexx|spineshatter"] = { 4, 4, -62, 1383 },
			["Kugellblitz|spineshatter"] = { 3, 2, -8, 252 },
			["Hanmeimei|spineshatter"] = { 4, 0, 16, 167 },
			["Reasonicus|spineshatter"] = { 2, 2, -39, 1277 },
			["Trongodx|spineshatter"] = { 4, 0, 16, 170 },
			["Nutcracky|spineshatter"] = { 1, 0, 4, 253 },
		},
	},
}

