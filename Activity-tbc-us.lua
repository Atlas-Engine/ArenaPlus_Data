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
	built = 1798181910,
	builtText = "2026-12-25 01:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 0, 1, -4, 218 },
			["Möxie|dreamscythe"] = { 0, 1, -3, 232 },
			["Swåcked|nightslayer"] = { 1, 0, 5, 251 },
			["Vcufratlead|nightslayer"] = { 1, 0, 2, 251 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 8, 5, 13, 218 },
			["Möxie|dreamscythe"] = { 8, 5, 30, 232 },
			["Swåcked|nightslayer"] = { 5, 0, 24, 251 },
			["Vcufratlead|nightslayer"] = { 5, 0, 8, 251 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 12, 9, 8, 218 },
			["Couchman|dreamscythe"] = { 12, 7, 14, 1264 },
			["Psilocybé|nightslayer"] = { 9, 8, -42, 1332 },
			["Cakæter|dreamscythe"] = { 10, 6, 24, 1238 },
			["Möxie|dreamscythe"] = { 8, 5, 30, 232 },
			["Lunyxd|nightslayer"] = { 4, 7, 13, 1405 },
			["Palapapa|nightslayer"] = { 10, 1, 51, 1392 },
			["Rjp|nightslayer"] = { 9, 0, 67, 1393 },
			["Lunytoon|nightslayer"] = { 5, 2, -11, 1358 },
			["Morepower|nightslayer"] = { 3, 2, 8, 1425 },
			["Swåcked|nightslayer"] = { 5, 0, 24, 251 },
			["Vcufratlead|nightslayer"] = { 5, 0, 8, 251 },
			["Yodead|nightslayer"] = { 0, 1, -15, 1420 },
		},
	},
}

