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
	built = 1796255913,
	builtText = "2026-12-02 06:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Abreez|nightslayer"] = { 13, 3, 51, 1105 },
			["Hotrae|nightslayer"] = { 13, 3, 43, 1170 },
			["Ryanin|dreamscythe"] = { 6, 7, -41, 1259 },
			["Gzlol|dreamscythe"] = { 3, 8, -52, 1060 },
			["Notwzbx|dreamscythe"] = { 4, 2, -6, 1060 },
			["Faeriejane|nightslayer"] = { 3, 1, 4, 1146 },
			["Grazmelkan|dreamscythe"] = { 4, 0, 35, 1059 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 34, 1059 },
			["Råe|nightslayer"] = { 3, 1, 7, 1060 },
			["Ariiana|nightslayer"] = { 2, 1, -23, 1014 },
			["Swåcked|nightslayer"] = { 2, 1, 10, 1013 },
			["Dillytree|dreamscythe"] = { 1, 1, 2, 1114 },
			["Kdawgr|nightslayer"] = { 2, 0, 5, 1338 },
			["Shaky|nightslayer"] = { 2, 0, 5, 1338 },
		},
	},
}

