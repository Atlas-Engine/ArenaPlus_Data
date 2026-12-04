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
	built = 1796374716,
	builtText = "2026-12-04 03:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 8, 17, -78, 161 },
			["Shigekazu|nightslayer"] = { 18, 2, 110, 160 },
			["Wílleh|nightslayer"] = { 18, 2, 110, 160 },
			["Yodead|nightslayer"] = { 5, 7, -17, 161 },
			["Couchman|dreamscythe"] = { 4, 4, -7, 160 },
			["Gzlol|dreamscythe"] = { 4, 4, -31, 160 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 8, 17, -78, 161 },
			["Yodead|nightslayer"] = { 8, 17, -79, 161 },
			["Shigekazu|nightslayer"] = { 18, 2, 110, 160 },
			["Wílleh|nightslayer"] = { 18, 2, 110, 160 },
			["Couchman|dreamscythe"] = { 4, 4, -7, 160 },
			["Gzlol|dreamscythe"] = { 4, 4, -31, 160 },
			["Coneily|nightslayer"] = { 3, 3, 9, 322 },
			["Notwzbx|dreamscythe"] = { 6, 0, 29, 340 },
			["Thundersháft|nightslayer"] = { 3, 3, 3, 322 },
			["Lekiz|dreamscythe"] = { 0, 1, -8, 340 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 8, 17, -78, 161 },
			["Yodead|nightslayer"] = { 8, 17, -79, 161 },
			["Shigekazu|nightslayer"] = { 18, 2, 110, 160 },
			["Wílleh|nightslayer"] = { 18, 2, 110, 160 },
			["Gzlol|dreamscythe"] = { 5, 4, -25, 160 },
			["Couchman|dreamscythe"] = { 4, 4, -7, 160 },
			["Coneily|nightslayer"] = { 3, 3, 9, 322 },
			["Notwzbx|dreamscythe"] = { 6, 0, 29, 340 },
			["Ryanin|dreamscythe"] = { 6, 0, 27, 371 },
			["Thundersháft|nightslayer"] = { 3, 3, 3, 322 },
			["Lekiz|dreamscythe"] = { 0, 1, -8, 340 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 8, 17, -78, 161 },
			["Yodead|nightslayer"] = { 8, 17, -79, 161 },
			["Shigekazu|nightslayer"] = { 18, 2, 110, 160 },
			["Wílleh|nightslayer"] = { 18, 2, 110, 160 },
			["Gzlol|dreamscythe"] = { 5, 4, -25, 160 },
			["Couchman|dreamscythe"] = { 4, 4, -7, 160 },
			["Ryanin|dreamscythe"] = { 7, 0, 32, 371 },
			["Coneily|nightslayer"] = { 3, 3, 9, 322 },
			["Notwzbx|dreamscythe"] = { 6, 0, 29, 340 },
			["Thundersháft|nightslayer"] = { 3, 3, 3, 322 },
			["Lekiz|dreamscythe"] = { 0, 1, -8, 340 },
		},
	},
}

