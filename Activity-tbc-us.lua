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
	built = 1798037914,
	builtText = "2026-12-23 09:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Peachnut|nightslayer"] = { 5, 3, 17, 339 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fanthom|nightslayer"] = { 13, 10, 45, 569 },
			["Redubbed|nightslayer"] = { 13, 10, 45, 569 },
			["Kipesh|nightslayer"] = { 8, 10, 7, 412 },
			["Peachnut|nightslayer"] = { 8, 10, 7, 339 },
			["Gzlol|dreamscythe"] = { 3, 6, -50, 519 },
			["Palapapa|nightslayer"] = { 7, 1, -21, 622 },
			["Rjp|nightslayer"] = { 7, 1, -18, 624 },
			["Ryanin|dreamscythe"] = { 3, 5, -57, 658 },
			["Clothfaté|nightslayer"] = { 7, 0, 53, 519 },
			["Kasupi|nightslayer"] = { 7, 0, 38, 519 },
			["Macestunloto|nightslayer"] = { 5, 2, -1, 717 },
			["Wzbx|dreamscythe"] = { 2, 3, 2, 699 },
			["Shigekazu|nightslayer"] = { 2, 0, 5, 543 },
			["Wílleh|nightslayer"] = { 2, 0, 5, 544 },
			["Clothfate|nightslayer"] = { 1, 0, 4, 519 },
			["Magechamp|nightslayer"] = { 0, 1, -8, 536 },
			["Qantas|nightslayer"] = { 1, 0, 4, 519 },
			["Xandxr|nightslayer"] = { 0, 1, -7, 537 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fanthom|nightslayer"] = { 13, 10, 45, 569 },
			["Redubbed|nightslayer"] = { 13, 10, 45, 569 },
			["Kipesh|nightslayer"] = { 8, 10, 7, 412 },
			["Peachnut|nightslayer"] = { 8, 10, 7, 339 },
			["Fannypacker|nightslayer"] = { 12, 0, 48, 722 },
			["Tycat|nightslayer"] = { 12, 0, 48, 722 },
			["Gzlol|dreamscythe"] = { 3, 6, -50, 519 },
			["Ryanin|dreamscythe"] = { 3, 6, -63, 658 },
			["Palapapa|nightslayer"] = { 7, 1, -21, 622 },
			["Rjp|nightslayer"] = { 7, 1, -18, 624 },
			["Clothfaté|nightslayer"] = { 7, 0, 53, 519 },
			["Kasupi|nightslayer"] = { 7, 0, 38, 519 },
			["Macestunloto|nightslayer"] = { 5, 2, -1, 717 },
			["Drïzz|nightslayer"] = { 1, 4, -18, 759 },
			["Ryybo|dreamscythe"] = { 2, 3, -11, 801 },
			["Taikkulol|nightslayer"] = { 1, 4, -33, 761 },
			["Wzbx|dreamscythe"] = { 2, 3, 2, 699 },
			["Rmbrain|nightslayer"] = { 4, 0, 6, 1419 },
			["Oppose|nightslayer"] = { 2, 1, -5, 812 },
			["Shigekazu|nightslayer"] = { 2, 0, 5, 543 },
			["Wílleh|nightslayer"] = { 2, 0, 5, 544 },
			["Clothfate|nightslayer"] = { 1, 0, 4, 519 },
			["Magechamp|nightslayer"] = { 0, 1, -8, 536 },
			["Qantas|nightslayer"] = { 1, 0, 4, 519 },
			["Xandxr|nightslayer"] = { 0, 1, -7, 537 },
		},
	},
}

