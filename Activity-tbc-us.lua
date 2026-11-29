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
	built = 1795953512,
	builtText = "2026-11-29 06:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Chankus|nightslayer"] = { 0, 1, -14, 161 },
			["Möxie|dreamscythe"] = { 1, 0, 2, 161 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Möxie|dreamscythe"] = { 12, 4, 42, 161 },
			["Allbirds|nightslayer"] = { 11, 1, 16, 295 },
			["Pays|nightslayer"] = { 11, 1, 0, 298 },
			["Shigekazu|nightslayer"] = { 2, 6, -35, 292 },
			["Wílleh|nightslayer"] = { 2, 6, -35, 292 },
			["Gzlol|dreamscythe"] = { 5, 2, 4, 341 },
			["Chankus|nightslayer"] = { 0, 1, -14, 161 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 21, 12, -19, 441 },
			["Notwzbx|dreamscythe"] = { 16, 10, 85, 521 },
			["Gzlol|dreamscythe"] = { 9, 15, -99, 341 },
			["Möxie|dreamscythe"] = { 12, 4, 42, 161 },
			["Allbirds|nightslayer"] = { 11, 1, 16, 295 },
			["Pays|nightslayer"] = { 11, 1, 0, 298 },
			["Shigekazu|nightslayer"] = { 2, 6, -35, 292 },
			["Wílleh|nightslayer"] = { 2, 6, -35, 292 },
			["Belgas|nightslayer"] = { 6, 0, 27, 638 },
			["Nesq|nightslayer"] = { 6, 0, 26, 640 },
			["Kohhan|nightslayer"] = { 2, 0, 14, 494 },
			["Tnyni|nightslayer"] = { 2, 0, 14, 496 },
			["Chankus|nightslayer"] = { 0, 1, -14, 161 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 21, 12, -19, 441 },
			["Notwzbx|dreamscythe"] = { 16, 10, 85, 521 },
			["Gzlol|dreamscythe"] = { 9, 15, -99, 341 },
			["Möxie|dreamscythe"] = { 12, 4, 42, 161 },
			["Allbirds|nightslayer"] = { 11, 1, 16, 295 },
			["Pays|nightslayer"] = { 11, 1, 0, 298 },
			["Xczv|dreamscythe"] = { 4, 6, -51, 755 },
			["Shigekazu|nightslayer"] = { 2, 6, -35, 292 },
			["Wílleh|nightslayer"] = { 2, 6, -35, 292 },
			["Belgas|nightslayer"] = { 6, 0, 27, 638 },
			["Nesq|nightslayer"] = { 6, 0, 26, 640 },
			["Kohhan|nightslayer"] = { 2, 0, 14, 494 },
			["Tnyni|nightslayer"] = { 2, 0, 14, 496 },
			["Chankus|nightslayer"] = { 0, 1, -14, 161 },
		},
	},
}

