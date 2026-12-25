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
	built = 1798185511,
	builtText = "2026-12-25 02:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Möxie|dreamscythe"] = { 1, 4, -30, 11 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Möxie|dreamscythe"] = { 1, 4, -30, 11 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Möxie|dreamscythe"] = { 1, 5, -33, 11 },
			["Gzlol|dreamscythe"] = { 0, 1, -4, 279 },
			["Swåcked|nightslayer"] = { 1, 0, 5, 311 },
			["Vcufratlead|nightslayer"] = { 1, 0, 2, 311 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Möxie|dreamscythe"] = { 9, 9, 0, 11 },
			["Gzlol|dreamscythe"] = { 8, 5, 13, 279 },
			["Swåcked|nightslayer"] = { 5, 0, 24, 311 },
			["Vcufratlead|nightslayer"] = { 5, 0, 8, 311 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 12, 9, 8, 279 },
			["Couchman|dreamscythe"] = { 12, 6, 19, 1324 },
			["Möxie|dreamscythe"] = { 9, 9, 0, 11 },
			["Psilocybé|nightslayer"] = { 9, 8, -42, 1392 },
			["Cakæter|dreamscythe"] = { 10, 6, 24, 1298 },
			["Lunytoon|nightslayer"] = { 5, 2, -11, 1418 },
			["Swåcked|nightslayer"] = { 5, 0, 24, 311 },
			["Vcufratlead|nightslayer"] = { 5, 0, 8, 311 },
		},
	},
}

