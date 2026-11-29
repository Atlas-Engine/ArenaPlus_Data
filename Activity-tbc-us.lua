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
	built = 1795960713,
	builtText = "2026-11-29 08:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Möxie|dreamscythe"] = { 9, 1, 34, 281 },
			["Chankus|nightslayer"] = { 0, 1, -14, 281 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Möxie|dreamscythe"] = { 12, 4, 42, 281 },
			["Allbirds|nightslayer"] = { 11, 1, 16, 415 },
			["Pays|nightslayer"] = { 11, 1, 0, 418 },
			["Gzlol|dreamscythe"] = { 5, 3, -4, 461 },
			["Shigekazu|nightslayer"] = { 2, 6, -35, 412 },
			["Wílleh|nightslayer"] = { 2, 6, -35, 412 },
			["Notwzbx|dreamscythe"] = { 1, 6, -9, 641 },
			["Ryanin|dreamscythe"] = { 5, 2, -14, 561 },
			["Kohhan|nightslayer"] = { 2, 0, 14, 614 },
			["Tnyni|nightslayer"] = { 2, 0, 14, 616 },
			["Chankus|nightslayer"] = { 0, 1, -14, 281 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 21, 12, -19, 561 },
			["Notwzbx|dreamscythe"] = { 16, 10, 85, 641 },
			["Gzlol|dreamscythe"] = { 9, 15, -99, 461 },
			["Möxie|dreamscythe"] = { 12, 4, 42, 281 },
			["Allbirds|nightslayer"] = { 11, 1, 16, 415 },
			["Pays|nightslayer"] = { 11, 1, 0, 418 },
			["Xczv|dreamscythe"] = { 4, 6, -51, 875 },
			["Shigekazu|nightslayer"] = { 2, 6, -35, 412 },
			["Wílleh|nightslayer"] = { 2, 6, -35, 412 },
			["Belgas|nightslayer"] = { 6, 0, 27, 758 },
			["Nesq|nightslayer"] = { 6, 0, 26, 760 },
			["Kohhan|nightslayer"] = { 2, 0, 14, 614 },
			["Tnyni|nightslayer"] = { 2, 0, 14, 616 },
			["Chankus|nightslayer"] = { 0, 1, -14, 281 },
		},
	},
}

