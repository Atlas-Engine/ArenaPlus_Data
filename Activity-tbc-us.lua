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
	built = 1796378317,
	builtText = "2026-12-04 04:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 8, 17, -78, 221 },
			["Yodead|nightslayer"] = { 8, 17, -79, 221 },
			["Shigekazu|nightslayer"] = { 18, 2, 110, 220 },
			["Wílleh|nightslayer"] = { 18, 2, 110, 220 },
			["Couchman|dreamscythe"] = { 4, 4, -7, 220 },
			["Gzlol|dreamscythe"] = { 4, 4, -31, 220 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 8, 17, -78, 221 },
			["Yodead|nightslayer"] = { 8, 17, -79, 221 },
			["Shigekazu|nightslayer"] = { 18, 2, 110, 220 },
			["Wílleh|nightslayer"] = { 18, 2, 110, 220 },
			["Couchman|dreamscythe"] = { 4, 4, -7, 220 },
			["Gzlol|dreamscythe"] = { 4, 4, -31, 220 },
			["Coneily|nightslayer"] = { 3, 3, 9, 382 },
			["Notwzbx|dreamscythe"] = { 6, 0, 29, 400 },
			["Ryanin|dreamscythe"] = { 6, 0, 27, 432 },
			["Thundersháft|nightslayer"] = { 3, 3, 3, 382 },
			["Lekiz|dreamscythe"] = { 0, 1, -8, 400 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 8, 17, -78, 221 },
			["Yodead|nightslayer"] = { 8, 17, -79, 221 },
			["Shigekazu|nightslayer"] = { 18, 2, 110, 220 },
			["Wílleh|nightslayer"] = { 18, 2, 110, 220 },
			["Gzlol|dreamscythe"] = { 5, 4, -25, 220 },
			["Couchman|dreamscythe"] = { 4, 4, -7, 220 },
			["Ryanin|dreamscythe"] = { 7, 0, 32, 432 },
			["Coneily|nightslayer"] = { 3, 3, 9, 382 },
			["Notwzbx|dreamscythe"] = { 6, 0, 29, 400 },
			["Thundersháft|nightslayer"] = { 3, 3, 3, 382 },
			["Lekiz|dreamscythe"] = { 0, 1, -8, 400 },
		},
	},
}

