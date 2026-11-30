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
	built = 1796007513,
	builtText = "2026-11-29 09:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Notwzbx|dreamscythe"] = { 5, 3, 19, 161 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 19, 12, -70, 256 },
			["Kiyt|dreamscythe"] = { 16, 14, 74, 254 },
			["Xczv|dreamscythe"] = { 16, 14, -36, 255 },
			["Gzlol|dreamscythe"] = { 14, 11, -14, 341 },
			["Notwzbx|dreamscythe"] = { 7, 7, -8, 161 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 19, 12, -70, 256 },
			["Kiyt|dreamscythe"] = { 16, 14, 74, 254 },
			["Xczv|dreamscythe"] = { 16, 14, -36, 255 },
			["Gzlol|dreamscythe"] = { 14, 11, -14, 341 },
			["Notwzbx|dreamscythe"] = { 7, 7, -8, 161 },
			["Möxie|dreamscythe"] = { 0, 3, -25, 424 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 24, 14, -84, 256 },
			["Gzlol|dreamscythe"] = { 19, 14, -18, 341 },
			["Kiyt|dreamscythe"] = { 16, 14, 74, 254 },
			["Xczv|dreamscythe"] = { 16, 14, -36, 255 },
			["Notwzbx|dreamscythe"] = { 8, 13, -17, 161 },
			["Möxie|dreamscythe"] = { 12, 7, 17, 424 },
			["Allbirds|nightslayer"] = { 11, 1, 16, 1195 },
			["Pays|nightslayer"] = { 11, 1, 0, 1198 },
			["Shigekazu|nightslayer"] = { 2, 6, -35, 1192 },
			["Wílleh|nightslayer"] = { 2, 6, -35, 1192 },
			["Kohhan|nightslayer"] = { 2, 0, 14, 1394 },
			["Tnyni|nightslayer"] = { 2, 0, 14, 1396 },
			["Chankus|nightslayer"] = { 0, 1, -14, 1061 },
		},
	},
}

