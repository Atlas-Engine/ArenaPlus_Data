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
	built = 1798520313,
	builtText = "2026-12-28 11:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Palapapa|nightslayer"] = { 9, 4, 25, 7 },
			["Yodead|nightslayer"] = { 9, 4, 61, 8 },
			["Doobmaxtwo|nightslayer"] = { 4, 6, -40, 36 },
			["Triylz|nightslayer"] = { 4, 6, -41, 37 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Palapapa|nightslayer"] = { 10, 5, 18, 7 },
			["Yodead|nightslayer"] = { 10, 4, 75, 8 },
			["Doobmaxtwo|nightslayer"] = { 7, 6, -12, 36 },
			["Triylz|nightslayer"] = { 7, 6, -13, 37 },
			["Fáylaxp|nightslayer"] = { 7, 4, -34, 77 },
			["Summerbear|nightslayer"] = { 7, 3, -21, 99 },
			["Drïzz|nightslayer"] = { 5, 2, 28, 66 },
			["Shigekazu|nightslayer"] = { 2, 5, -42, 93 },
			["Taikkulol|nightslayer"] = { 5, 2, 7, 70 },
			["Wílleh|nightslayer"] = { 2, 5, -42, 93 },
			["Hillarybankz|nightslayer"] = { 5, 1, 44, 147 },
			["Inyokid|nightslayer"] = { 5, 1, 44, 146 },
			["Dragoon|nightslayer"] = { 0, 1, -5, 99 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Palapapa|nightslayer"] = { 10, 5, 18, 7 },
			["Yodead|nightslayer"] = { 10, 4, 75, 8 },
			["Doobmaxtwo|nightslayer"] = { 7, 6, -12, 36 },
			["Triylz|nightslayer"] = { 7, 6, -13, 37 },
			["Fáylaxp|nightslayer"] = { 7, 4, -34, 77 },
			["Summerbear|nightslayer"] = { 7, 3, -21, 99 },
			["Drïzz|nightslayer"] = { 5, 2, 28, 66 },
			["Shigekazu|nightslayer"] = { 2, 5, -42, 93 },
			["Taikkulol|nightslayer"] = { 5, 2, 7, 70 },
			["Wílleh|nightslayer"] = { 2, 5, -42, 93 },
			["Hillarybankz|nightslayer"] = { 5, 1, 44, 147 },
			["Inyokid|nightslayer"] = { 5, 1, 44, 146 },
			["Dragoon|nightslayer"] = { 0, 1, -5, 99 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Palapapa|nightslayer"] = { 10, 5, 18, 7 },
			["Yodead|nightslayer"] = { 10, 4, 75, 8 },
			["Doobmaxtwo|nightslayer"] = { 7, 6, -12, 36 },
			["Triylz|nightslayer"] = { 7, 6, -13, 37 },
			["Fáylaxp|nightslayer"] = { 7, 4, -34, 77 },
			["Summerbear|nightslayer"] = { 7, 3, -21, 99 },
			["Drïzz|nightslayer"] = { 5, 2, 28, 66 },
			["Shigekazu|nightslayer"] = { 2, 5, -42, 93 },
			["Taikkulol|nightslayer"] = { 5, 2, 7, 70 },
			["Wílleh|nightslayer"] = { 2, 5, -42, 93 },
			["Hillarybankz|nightslayer"] = { 5, 1, 44, 147 },
			["Inyokid|nightslayer"] = { 5, 1, 44, 146 },
			["Dragoon|nightslayer"] = { 0, 1, -5, 99 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 24, 18, 54, 1326 },
			["Quirkydomes|dreamscythe"] = { 24, 18, 57, 1309 },
			["Palapapa|nightslayer"] = { 10, 5, 18, 7 },
			["Yodead|nightslayer"] = { 10, 4, 75, 8 },
			["Doobmaxtwo|nightslayer"] = { 7, 6, -12, 36 },
			["Jarvilber|nightslayer"] = { 10, 3, -16, 1344 },
			["Shigekazu|nightslayer"] = { 7, 6, -13, 93 },
			["Triylz|nightslayer"] = { 7, 6, -13, 37 },
			["Wílleh|nightslayer"] = { 7, 6, -13, 93 },
			["Fáylaxp|nightslayer"] = { 7, 4, -34, 77 },
			["Summerbear|nightslayer"] = { 7, 3, -21, 99 },
			["Drïzz|nightslayer"] = { 5, 2, 28, 66 },
			["Taikkulol|nightslayer"] = { 5, 2, 7, 70 },
			["Hillarybankz|nightslayer"] = { 5, 1, 44, 147 },
			["Inyokid|nightslayer"] = { 5, 1, 44, 146 },
			["Sparqr|nightslayer"] = { 5, 1, 21, 778 },
			["Gzlol|dreamscythe"] = { 2, 0, 10, 1359 },
			["Dragoon|nightslayer"] = { 0, 1, -5, 99 },
		},
	},
}

