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
	built = 1798192709,
	builtText = "2026-12-25 04:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 4, 2, 7, 58 },
			["Gzlol|dreamscythe"] = { 2, 4, -23, 38 },
			["Cakæter|dreamscythe"] = { 0, 1, -12, 38 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 4, 2, 7, 58 },
			["Gzlol|dreamscythe"] = { 2, 4, -23, 38 },
			["Ryanin|dreamscythe"] = { 5, 1, 27, 102 },
			["Möxie|dreamscythe"] = { 1, 4, -30, 131 },
			["Cakæter|dreamscythe"] = { 0, 1, -12, 38 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 4, 2, 7, 58 },
			["Gzlol|dreamscythe"] = { 2, 4, -23, 38 },
			["Ryanin|dreamscythe"] = { 5, 1, 27, 102 },
			["Möxie|dreamscythe"] = { 1, 4, -30, 131 },
			["Cakæter|dreamscythe"] = { 0, 1, -12, 38 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 10, 9, -10, 38 },
			["Möxie|dreamscythe"] = { 9, 9, 0, 131 },
			["Couchman|dreamscythe"] = { 4, 2, 7, 58 },
			["Ryanin|dreamscythe"] = { 5, 1, 27, 102 },
			["Swåcked|nightslayer"] = { 5, 0, 24, 431 },
			["Vcufratlead|nightslayer"] = { 5, 0, 8, 431 },
			["Cakæter|dreamscythe"] = { 0, 1, -12, 38 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 10, 9, -10, 38 },
			["Möxie|dreamscythe"] = { 9, 9, 0, 131 },
			["Couchman|dreamscythe"] = { 4, 2, 7, 58 },
			["Ryanin|dreamscythe"] = { 5, 1, 27, 102 },
			["Swåcked|nightslayer"] = { 5, 0, 24, 431 },
			["Vcufratlead|nightslayer"] = { 5, 0, 8, 431 },
			["Cakæter|dreamscythe"] = { 2, 1, -8, 38 },
		},
	},
}

