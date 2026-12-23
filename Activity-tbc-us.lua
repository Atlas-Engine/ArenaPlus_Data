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
	built = 1798030714,
	builtText = "2026-12-23 07:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Peachnut|nightslayer"] = { 5, 3, 17, 219 },
			["Kipesh|nightslayer"] = { 4, 1, 17, 292 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fanthom|nightslayer"] = { 13, 10, 45, 449 },
			["Redubbed|nightslayer"] = { 13, 10, 45, 449 },
			["Kipesh|nightslayer"] = { 8, 10, 7, 292 },
			["Peachnut|nightslayer"] = { 8, 10, 7, 219 },
			["Fannypacker|nightslayer"] = { 12, 0, 48, 602 },
			["Tycat|nightslayer"] = { 12, 0, 48, 602 },
			["Gzlol|dreamscythe"] = { 3, 6, -50, 399 },
			["Ryanin|dreamscythe"] = { 3, 6, -63, 538 },
			["Palapapa|nightslayer"] = { 7, 1, -21, 502 },
			["Rjp|nightslayer"] = { 7, 1, -18, 504 },
			["Clothfaté|nightslayer"] = { 7, 0, 53, 399 },
			["Kasupi|nightslayer"] = { 7, 0, 38, 399 },
			["Macestunloto|nightslayer"] = { 5, 2, -1, 597 },
			["Drïzz|nightslayer"] = { 1, 4, -18, 639 },
			["Ryybo|dreamscythe"] = { 2, 3, -11, 681 },
			["Taikkulol|nightslayer"] = { 1, 4, -33, 641 },
			["Wzbx|dreamscythe"] = { 2, 3, 2, 579 },
			["Oppose|nightslayer"] = { 2, 1, -5, 692 },
			["Shigekazu|nightslayer"] = { 2, 0, 5, 423 },
			["Wílleh|nightslayer"] = { 2, 0, 5, 424 },
			["Clothfate|nightslayer"] = { 1, 0, 4, 399 },
			["Magechamp|nightslayer"] = { 0, 1, -8, 416 },
			["Qantas|nightslayer"] = { 1, 0, 4, 399 },
			["Xandxr|nightslayer"] = { 0, 1, -7, 417 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fanthom|nightslayer"] = { 13, 10, 45, 449 },
			["Redubbed|nightslayer"] = { 13, 10, 45, 449 },
			["Kipesh|nightslayer"] = { 8, 10, 7, 292 },
			["Peachnut|nightslayer"] = { 8, 10, 7, 219 },
			["Fannypacker|nightslayer"] = { 12, 0, 48, 602 },
			["Tycat|nightslayer"] = { 12, 0, 48, 602 },
			["Sparqr|nightslayer"] = { 6, 4, 3, 1405 },
			["Gzlol|dreamscythe"] = { 3, 6, -50, 399 },
			["Ryanin|dreamscythe"] = { 3, 6, -63, 538 },
			["Palapapa|nightslayer"] = { 7, 1, -21, 502 },
			["Rjp|nightslayer"] = { 7, 1, -18, 504 },
			["Clothfaté|nightslayer"] = { 7, 0, 53, 399 },
			["Kasupi|nightslayer"] = { 7, 0, 38, 399 },
			["Macestunloto|nightslayer"] = { 5, 2, -1, 597 },
			["Drïzz|nightslayer"] = { 1, 4, -18, 639 },
			["Ryybo|dreamscythe"] = { 2, 3, -11, 681 },
			["Taikkulol|nightslayer"] = { 1, 4, -33, 641 },
			["Wzbx|dreamscythe"] = { 2, 3, 2, 579 },
			["Rmbrain|nightslayer"] = { 4, 0, 6, 1299 },
			["Oppose|nightslayer"] = { 2, 1, -5, 692 },
			["Shigekazu|nightslayer"] = { 2, 0, 5, 423 },
			["Wílleh|nightslayer"] = { 2, 0, 5, 424 },
			["Clothfate|nightslayer"] = { 1, 0, 4, 399 },
			["Magechamp|nightslayer"] = { 0, 1, -8, 416 },
			["Qantas|nightslayer"] = { 1, 0, 4, 399 },
			["Xandxr|nightslayer"] = { 0, 1, -7, 417 },
		},
	},
}

