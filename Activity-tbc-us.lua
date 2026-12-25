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
	built = 1798178310,
	builtText = "2026-12-25 12:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 0, 1, -4, 158 },
			["Möxie|dreamscythe"] = { 0, 1, -3, 172 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 8, 5, 13, 158 },
			["Möxie|dreamscythe"] = { 8, 5, 30, 172 },
			["Swåcked|nightslayer"] = { 5, 0, 24, 191 },
			["Vcufratlead|nightslayer"] = { 5, 0, 8, 191 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 8, 5, 13, 158 },
			["Möxie|dreamscythe"] = { 8, 5, 30, 172 },
			["Swåcked|nightslayer"] = { 5, 0, 24, 191 },
			["Vcufratlead|nightslayer"] = { 5, 0, 8, 191 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Möxie|dreamscythe"] = { 28, 25, 104, 172 },
			["Gzlol|dreamscythe"] = { 26, 24, -31, 158 },
			["Morepower|nightslayer"] = { 18, 16, -71, 1365 },
			["Yodead|nightslayer"] = { 11, 9, -73, 1360 },
			["Couchman|dreamscythe"] = { 12, 7, 14, 1204 },
			["Psilocybé|nightslayer"] = { 10, 9, -53, 1272 },
			["Palapapa|nightslayer"] = { 15, 3, 47, 1332 },
			["Cakæter|dreamscythe"] = { 10, 6, 24, 1178 },
			["Albophd|nightslayer"] = { 8, 6, -23, 1397 },
			["Tehexd|nightslayer"] = { 8, 6, 34, 1397 },
			["Lunyxd|nightslayer"] = { 5, 7, 19, 1345 },
			["Arpx|nightslayer"] = { 6, 3, -45, 1404 },
			["Rjp|nightslayer"] = { 9, 0, 67, 1333 },
			["Lunytoon|nightslayer"] = { 5, 2, -11, 1298 },
			["Swåcked|nightslayer"] = { 5, 0, 24, 191 },
			["Vcufratlead|nightslayer"] = { 5, 0, 8, 191 },
		},
	},
}

