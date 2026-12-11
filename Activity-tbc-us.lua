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
	built = 1796965113,
	builtText = "2026-12-10 11:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 1, 0, 1, 154 },
			["Yodead|nightslayer"] = { 1, 0, 1, 163 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 11, 1, 7, 154 },
			["Yodead|nightslayer"] = { 11, 1, 16, 163 },
			["Gzlol|dreamscythe"] = { 1, 8, -42, 231 },
			["Ryanin|dreamscythe"] = { 0, 7, -72, 279 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 11, 1, 7, 154 },
			["Yodead|nightslayer"] = { 11, 1, 16, 163 },
			["Gzlol|dreamscythe"] = { 1, 9, -45, 231 },
			["Ryanin|dreamscythe"] = { 0, 7, -72, 279 },
			["Doobmax|nightslayer"] = { 1, 0, 2, 411 },
			["Triylz|nightslayer"] = { 1, 0, 2, 411 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 7, 20, -119, 231 },
			["Morepower|nightslayer"] = { 24, 2, 55, 154 },
			["Ryanin|dreamscythe"] = { 9, 15, -70, 279 },
			["Couchman|dreamscythe"] = { 7, 10, -28, 1348 },
			["Notwzbx|dreamscythe"] = { 8, 9, -8, 1311 },
			["Yodead|nightslayer"] = { 12, 2, -2, 163 },
			["Xpectdeath|nightslayer"] = { 12, 0, 54, 1394 },
			["Fanthom|nightslayer"] = { 2, 8, 2, 1338 },
			["Redubbed|nightslayer"] = { 2, 8, 2, 1338 },
			["Homewardbone|nightslayer"] = { 0, 4, -50, 1131 },
			["Shutrmcgnome|nightslayer"] = { 3, 1, 8, 1278 },
			["Deanski|nightslayer"] = { 2, 0, 5, 1280 },
			["Execuite|nightslayer"] = { 2, 0, 12, 1131 },
			["Hardx|nightslayer"] = { 2, 0, 2, 1282 },
			["Ogclonez|nightslayer"] = { 2, 0, 18, 1131 },
			["Schmoops|nightslayer"] = { 1, 1, 2, 1289 },
			["Doobmax|nightslayer"] = { 1, 0, 2, 411 },
			["Triylz|nightslayer"] = { 1, 0, 2, 411 },
		},
	},
}

