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

ns.ACTIVITY_BY_REGION["tbc-us"] = {
	built = 1796860715,
	builtText = "2026-12-09 06:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Prettysnéaky|dreamscythe"] = { 8, 1, 51, 66 },
			["Neytïrï|dreamscythe"] = { 4, 0, 15, 111 },
			["Ryanin|dreamscythe"] = { 3, 0, 9, 111 },
			["Creationw|nightslayer"] = { 0, 1, -21, 111 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Prettysnéaky|dreamscythe"] = { 8, 1, 51, 66 },
			["Neytïrï|dreamscythe"] = { 4, 0, 15, 111 },
			["Ryanin|dreamscythe"] = { 3, 0, 9, 111 },
			["Creationw|nightslayer"] = { 0, 1, -21, 111 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Prettysnéaky|dreamscythe"] = { 8, 1, 51, 66 },
			["Neytïrï|dreamscythe"] = { 4, 0, 15, 111 },
			["Ryanin|dreamscythe"] = { 3, 0, 9, 111 },
			["Creationw|nightslayer"] = { 0, 1, -21, 111 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Duudah|nightslayer"] = { 4, 6, -38, 1078 },
			["Prettysnéaky|dreamscythe"] = { 8, 1, 51, 66 },
			["Gzlol|dreamscythe"] = { 7, 1, 19, 1371 },
			["Varedis|dreamscythe"] = { 7, 0, 25, 1371 },
			["Cutelilgirl|dreamscythe"] = { 5, 0, 10, 1126 },
			["Swackedx|dreamscythe"] = { 5, 0, 0, 1092 },
			["Neytïrï|dreamscythe"] = { 4, 0, 15, 111 },
			["Ryanin|dreamscythe"] = { 3, 0, 9, 111 },
			["Creationw|nightslayer"] = { 0, 1, -21, 111 },
			["Morepower|nightslayer"] = { 1, 0, 8, 1371 },
			["Notwzbx|dreamscythe"] = { 0, 1, -6, 1371 },
			["Yodead|nightslayer"] = { 1, 0, 5, 1371 },
		},
	},
}

