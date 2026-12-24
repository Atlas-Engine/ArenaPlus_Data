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
	built = 1798073913,
	builtText = "2026-12-23 07:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fanthom|nightslayer"] = { 13, 10, 45, 1169 },
			["Redubbed|nightslayer"] = { 13, 10, 45, 1169 },
			["Kipesh|nightslayer"] = { 8, 10, 7, 1012 },
			["Peachnut|nightslayer"] = { 8, 10, 7, 939 },
			["Fannypacker|nightslayer"] = { 12, 0, 48, 1322 },
			["Tycat|nightslayer"] = { 12, 0, 48, 1322 },
			["Gzlol|dreamscythe"] = { 3, 6, -50, 1119 },
			["Ryanin|dreamscythe"] = { 3, 6, -63, 1258 },
			["Palapapa|nightslayer"] = { 7, 1, -21, 1222 },
			["Rjp|nightslayer"] = { 7, 1, -18, 1224 },
			["Clothfaté|nightslayer"] = { 7, 0, 53, 1119 },
			["Kasupi|nightslayer"] = { 7, 0, 38, 1119 },
			["Macestunloto|nightslayer"] = { 5, 2, -1, 1317 },
			["Drïzz|nightslayer"] = { 1, 4, -18, 1359 },
			["Ryybo|dreamscythe"] = { 2, 3, -11, 1401 },
			["Taikkulol|nightslayer"] = { 1, 4, -33, 1361 },
			["Wzbx|dreamscythe"] = { 2, 3, 2, 1299 },
			["Oppose|nightslayer"] = { 2, 1, -5, 1412 },
			["Shigekazu|nightslayer"] = { 2, 0, 5, 1143 },
			["Wílleh|nightslayer"] = { 2, 0, 5, 1144 },
			["Clothfate|nightslayer"] = { 1, 0, 4, 1119 },
			["Magechamp|nightslayer"] = { 0, 1, -8, 1136 },
			["Qantas|nightslayer"] = { 1, 0, 4, 1119 },
			["Xandxr|nightslayer"] = { 0, 1, -7, 1137 },
		},
	},
}

