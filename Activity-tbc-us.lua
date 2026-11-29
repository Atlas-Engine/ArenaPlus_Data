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
	built = 1795946314,
	builtText = "2026-11-29 04:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Chankus|nightslayer"] = { 0, 1, -14, 41 },
			["Möxie|dreamscythe"] = { 1, 0, 2, 41 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Pays|nightslayer"] = { 11, 1, 0, 178 },
			["Möxie|dreamscythe"] = { 9, 1, 34, 41 },
			["Shigekazu|nightslayer"] = { 2, 5, -23, 172 },
			["Wílleh|nightslayer"] = { 2, 5, -23, 172 },
			["Allbirds|nightslayer"] = { 5, 1, 7, 175 },
			["Chankus|nightslayer"] = { 0, 1, -14, 41 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Möxie|dreamscythe"] = { 12, 4, 42, 41 },
			["Allbirds|nightslayer"] = { 11, 1, 16, 175 },
			["Pays|nightslayer"] = { 11, 1, 0, 178 },
			["Shigekazu|nightslayer"] = { 2, 6, -35, 172 },
			["Wílleh|nightslayer"] = { 2, 6, -35, 172 },
			["Gzlol|dreamscythe"] = { 5, 2, 4, 221 },
			["Ryanin|dreamscythe"] = { 5, 2, -14, 321 },
			["Chankus|nightslayer"] = { 0, 1, -14, 41 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 21, 12, -19, 321 },
			["Notwzbx|dreamscythe"] = { 16, 10, 85, 401 },
			["Gzlol|dreamscythe"] = { 9, 15, -99, 221 },
			["Möxie|dreamscythe"] = { 12, 4, 42, 41 },
			["Allbirds|nightslayer"] = { 11, 1, 16, 175 },
			["Pays|nightslayer"] = { 11, 1, 0, 178 },
			["Xczv|dreamscythe"] = { 4, 6, -51, 635 },
			["Shigekazu|nightslayer"] = { 2, 6, -35, 172 },
			["Wílleh|nightslayer"] = { 2, 6, -35, 172 },
			["Belgas|nightslayer"] = { 6, 0, 27, 518 },
			["Nesq|nightslayer"] = { 6, 0, 26, 520 },
			["Kohhan|nightslayer"] = { 2, 0, 14, 374 },
			["Tnyni|nightslayer"] = { 2, 0, 14, 377 },
			["Chankus|nightslayer"] = { 0, 1, -14, 41 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 21, 12, -19, 321 },
			["Notwzbx|dreamscythe"] = { 16, 10, 85, 401 },
			["Gzlol|dreamscythe"] = { 9, 15, -99, 221 },
			["Möxie|dreamscythe"] = { 12, 4, 42, 41 },
			["Allbirds|nightslayer"] = { 11, 1, 16, 175 },
			["Pays|nightslayer"] = { 11, 1, 0, 178 },
			["Xczv|dreamscythe"] = { 4, 6, -51, 635 },
			["Shigekazu|nightslayer"] = { 2, 6, -35, 172 },
			["Wílleh|nightslayer"] = { 2, 6, -35, 172 },
			["Belgas|nightslayer"] = { 6, 0, 27, 518 },
			["Nesq|nightslayer"] = { 6, 0, 26, 520 },
			["Kohhan|nightslayer"] = { 2, 0, 14, 374 },
			["Tnyni|nightslayer"] = { 2, 0, 14, 377 },
			["Chankus|nightslayer"] = { 0, 1, -14, 41 },
		},
	},
}

