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
	built = 1798048713,
	builtText = "2026-12-23 12:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 8, 10, 7, 592 },
			["Peachnut|nightslayer"] = { 5, 3, 17, 519 },
			["Clothfaté|nightslayer"] = { 7, 0, 53, 699 },
			["Gzlol|dreamscythe"] = { 3, 4, -30, 699 },
			["Kasupi|nightslayer"] = { 7, 0, 38, 699 },
			["Clothfate|nightslayer"] = { 1, 0, 4, 699 },
			["Magechamp|nightslayer"] = { 0, 1, -8, 716 },
			["Qantas|nightslayer"] = { 1, 0, 4, 699 },
			["Xandxr|nightslayer"] = { 0, 1, -7, 717 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fanthom|nightslayer"] = { 13, 10, 45, 749 },
			["Redubbed|nightslayer"] = { 13, 10, 45, 749 },
			["Kipesh|nightslayer"] = { 8, 10, 7, 592 },
			["Peachnut|nightslayer"] = { 8, 10, 7, 519 },
			["Fannypacker|nightslayer"] = { 12, 0, 48, 902 },
			["Tycat|nightslayer"] = { 12, 0, 48, 902 },
			["Gzlol|dreamscythe"] = { 3, 6, -50, 699 },
			["Ryanin|dreamscythe"] = { 3, 6, -63, 838 },
			["Palapapa|nightslayer"] = { 7, 1, -21, 802 },
			["Rjp|nightslayer"] = { 7, 1, -18, 804 },
			["Clothfaté|nightslayer"] = { 7, 0, 53, 699 },
			["Kasupi|nightslayer"] = { 7, 0, 38, 699 },
			["Macestunloto|nightslayer"] = { 5, 2, -1, 897 },
			["Drïzz|nightslayer"] = { 1, 4, -18, 939 },
			["Ryybo|dreamscythe"] = { 2, 3, -11, 981 },
			["Taikkulol|nightslayer"] = { 1, 4, -33, 941 },
			["Wzbx|dreamscythe"] = { 2, 3, 2, 879 },
			["Oppose|nightslayer"] = { 2, 1, -5, 992 },
			["Shigekazu|nightslayer"] = { 2, 0, 5, 723 },
			["Wílleh|nightslayer"] = { 2, 0, 5, 724 },
			["Clothfate|nightslayer"] = { 1, 0, 4, 699 },
			["Magechamp|nightslayer"] = { 0, 1, -8, 716 },
			["Qantas|nightslayer"] = { 1, 0, 4, 699 },
			["Xandxr|nightslayer"] = { 0, 1, -7, 717 },
		},
	},
}

