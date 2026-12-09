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
	built = 1796806712,
	builtText = "2026-12-09 03:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Duudah|nightslayer"] = { 4, 6, -38, 178 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Duudah|nightslayer"] = { 4, 6, -38, 178 },
			["Cutelilgirl|dreamscythe"] = { 5, 0, 10, 226 },
			["Swackedx|dreamscythe"] = { 5, 0, 0, 192 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Duudah|nightslayer"] = { 4, 6, -38, 178 },
			["Gzlol|dreamscythe"] = { 7, 1, 19, 471 },
			["Varedis|dreamscythe"] = { 7, 0, 25, 471 },
			["Cutelilgirl|dreamscythe"] = { 5, 0, 10, 226 },
			["Swackedx|dreamscythe"] = { 5, 0, 0, 192 },
			["Morepower|nightslayer"] = { 1, 0, 8, 471 },
			["Notwzbx|dreamscythe"] = { 0, 1, -6, 471 },
			["Yodead|nightslayer"] = { 1, 0, 5, 471 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 19, 7, 65, 471 },
			["Oxwm|dreamscythe"] = { 9, 3, 12, 1420 },
			["Tsoding|dreamscythe"] = { 9, 3, 54, 1420 },
			["Duudah|nightslayer"] = { 4, 6, -38, 178 },
			["Varedis|dreamscythe"] = { 7, 0, 25, 471 },
			["Cutelilgirl|dreamscythe"] = { 5, 0, 10, 226 },
			["Swackedx|dreamscythe"] = { 5, 0, 0, 192 },
			["Ðade|nightslayer"] = { 0, 1, 0, 1420 },
			["Morepower|nightslayer"] = { 1, 0, 8, 471 },
			["Notwzbx|dreamscythe"] = { 0, 1, -6, 471 },
			["Yodead|nightslayer"] = { 1, 0, 5, 471 },
		},
	},
}

