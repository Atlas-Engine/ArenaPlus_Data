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
	built = 1798516712,
	builtText = "2026-12-28 10:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Fáylaxp|nightslayer"] = { 7, 4, -34, 17 },
			["Summerbear|nightslayer"] = { 7, 3, -21, 39 },
			["Shigekazu|nightslayer"] = { 2, 5, -42, 33 },
			["Taikkulol|nightslayer"] = { 5, 2, 7, 10 },
			["Wílleh|nightslayer"] = { 2, 5, -42, 33 },
			["Doobmaxtwo|nightslayer"] = { 3, 0, 28, 39 },
			["Drïzz|nightslayer"] = { 2, 1, 15, 39 },
			["Triylz|nightslayer"] = { 3, 0, 28, 39 },
			["Palapapa|nightslayer"] = { 1, 1, -7, 39 },
			["Dragoon|nightslayer"] = { 0, 1, -5, 39 },
			["Yodead|nightslayer"] = { 1, 0, 14, 39 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Fáylaxp|nightslayer"] = { 7, 4, -34, 17 },
			["Summerbear|nightslayer"] = { 7, 3, -21, 39 },
			["Shigekazu|nightslayer"] = { 2, 5, -42, 33 },
			["Taikkulol|nightslayer"] = { 5, 2, 7, 10 },
			["Wílleh|nightslayer"] = { 2, 5, -42, 33 },
			["Hillarybankz|nightslayer"] = { 5, 1, 44, 87 },
			["Inyokid|nightslayer"] = { 5, 1, 44, 86 },
			["Doobmaxtwo|nightslayer"] = { 3, 0, 28, 39 },
			["Drïzz|nightslayer"] = { 2, 1, 15, 39 },
			["Triylz|nightslayer"] = { 3, 0, 28, 39 },
			["Palapapa|nightslayer"] = { 1, 1, -7, 39 },
			["Dragoon|nightslayer"] = { 0, 1, -5, 39 },
			["Yodead|nightslayer"] = { 1, 0, 14, 39 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Fáylaxp|nightslayer"] = { 7, 4, -34, 17 },
			["Summerbear|nightslayer"] = { 7, 3, -21, 39 },
			["Shigekazu|nightslayer"] = { 2, 5, -42, 33 },
			["Taikkulol|nightslayer"] = { 5, 2, 7, 10 },
			["Wílleh|nightslayer"] = { 2, 5, -42, 33 },
			["Hillarybankz|nightslayer"] = { 5, 1, 44, 87 },
			["Inyokid|nightslayer"] = { 5, 1, 44, 86 },
			["Doobmaxtwo|nightslayer"] = { 3, 0, 28, 39 },
			["Drïzz|nightslayer"] = { 2, 1, 15, 39 },
			["Triylz|nightslayer"] = { 3, 0, 28, 39 },
			["Palapapa|nightslayer"] = { 1, 1, -7, 39 },
			["Dragoon|nightslayer"] = { 0, 1, -5, 39 },
			["Yodead|nightslayer"] = { 1, 0, 14, 39 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fáylaxp|nightslayer"] = { 7, 4, -34, 17 },
			["Summerbear|nightslayer"] = { 7, 3, -21, 39 },
			["Shigekazu|nightslayer"] = { 2, 5, -42, 33 },
			["Taikkulol|nightslayer"] = { 5, 2, 7, 10 },
			["Wílleh|nightslayer"] = { 2, 5, -42, 33 },
			["Hillarybankz|nightslayer"] = { 5, 1, 44, 87 },
			["Inyokid|nightslayer"] = { 5, 1, 44, 86 },
			["Sparqr|nightslayer"] = { 5, 1, 21, 718 },
			["Doobmaxtwo|nightslayer"] = { 3, 0, 28, 39 },
			["Drïzz|nightslayer"] = { 2, 1, 15, 39 },
			["Triylz|nightslayer"] = { 3, 0, 28, 39 },
			["Palapapa|nightslayer"] = { 1, 1, -7, 39 },
			["Dragoon|nightslayer"] = { 0, 1, -5, 39 },
			["Yodead|nightslayer"] = { 1, 0, 14, 39 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 24, 18, 54, 1266 },
			["Quirkydomes|dreamscythe"] = { 24, 18, 57, 1249 },
			["Shigekazu|nightslayer"] = { 8, 7, -19, 33 },
			["Wílleh|nightslayer"] = { 8, 7, -19, 33 },
			["Jarvilber|nightslayer"] = { 10, 3, -16, 1284 },
			["Fáylaxp|nightslayer"] = { 7, 4, -34, 17 },
			["Summerbear|nightslayer"] = { 7, 3, -21, 39 },
			["Henra|nightslayer"] = { 4, 3, -23, 1417 },
			["Taikkulol|nightslayer"] = { 5, 2, 7, 10 },
			["Hillarybankz|nightslayer"] = { 5, 1, 44, 87 },
			["Inyokid|nightslayer"] = { 5, 1, 44, 86 },
			["Sparqr|nightslayer"] = { 5, 1, 21, 718 },
			["Sllan|nightslayer"] = { 5, 0, 35, 1436 },
			["Doobmaxtwo|nightslayer"] = { 3, 0, 28, 39 },
			["Drïzz|nightslayer"] = { 2, 1, 15, 39 },
			["Triylz|nightslayer"] = { 3, 0, 28, 39 },
			["Gzlol|dreamscythe"] = { 2, 0, 10, 1299 },
			["Palapapa|nightslayer"] = { 1, 1, -7, 39 },
			["Dragoon|nightslayer"] = { 0, 1, -5, 39 },
			["Yodead|nightslayer"] = { 1, 0, 14, 39 },
		},
	},
}

