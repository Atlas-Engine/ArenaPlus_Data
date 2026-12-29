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
	built = 1798523912,
	builtText = "2026-12-29 12:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Palapapa|nightslayer"] = { 10, 5, 18, 67 },
			["Yodead|nightslayer"] = { 10, 4, 75, 68 },
			["Doobmaxtwo|nightslayer"] = { 7, 6, -12, 96 },
			["Triylz|nightslayer"] = { 7, 6, -13, 97 },
			["Fáylaxp|nightslayer"] = { 7, 4, -34, 137 },
			["Summerbear|nightslayer"] = { 7, 3, -21, 159 },
			["Drïzz|nightslayer"] = { 5, 2, 28, 126 },
			["Shigekazu|nightslayer"] = { 2, 5, -42, 153 },
			["Taikkulol|nightslayer"] = { 5, 2, 7, 130 },
			["Wílleh|nightslayer"] = { 2, 5, -42, 153 },
			["Dragoon|nightslayer"] = { 0, 1, -5, 159 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Palapapa|nightslayer"] = { 10, 5, 18, 67 },
			["Yodead|nightslayer"] = { 10, 4, 75, 68 },
			["Doobmaxtwo|nightslayer"] = { 7, 6, -12, 96 },
			["Triylz|nightslayer"] = { 7, 6, -13, 97 },
			["Fáylaxp|nightslayer"] = { 7, 4, -34, 137 },
			["Summerbear|nightslayer"] = { 7, 3, -21, 159 },
			["Drïzz|nightslayer"] = { 5, 2, 28, 126 },
			["Shigekazu|nightslayer"] = { 2, 5, -42, 153 },
			["Taikkulol|nightslayer"] = { 5, 2, 7, 130 },
			["Wílleh|nightslayer"] = { 2, 5, -42, 153 },
			["Hillarybankz|nightslayer"] = { 5, 1, 44, 207 },
			["Inyokid|nightslayer"] = { 5, 1, 44, 206 },
			["Dragoon|nightslayer"] = { 0, 1, -5, 159 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Palapapa|nightslayer"] = { 10, 5, 18, 67 },
			["Yodead|nightslayer"] = { 10, 4, 75, 68 },
			["Doobmaxtwo|nightslayer"] = { 7, 6, -12, 96 },
			["Triylz|nightslayer"] = { 7, 6, -13, 97 },
			["Fáylaxp|nightslayer"] = { 7, 4, -34, 137 },
			["Summerbear|nightslayer"] = { 7, 3, -21, 159 },
			["Drïzz|nightslayer"] = { 5, 2, 28, 126 },
			["Shigekazu|nightslayer"] = { 2, 5, -42, 153 },
			["Taikkulol|nightslayer"] = { 5, 2, 7, 130 },
			["Wílleh|nightslayer"] = { 2, 5, -42, 153 },
			["Hillarybankz|nightslayer"] = { 5, 1, 44, 207 },
			["Inyokid|nightslayer"] = { 5, 1, 44, 206 },
			["Dragoon|nightslayer"] = { 0, 1, -5, 159 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 24, 18, 54, 1386 },
			["Quirkydomes|dreamscythe"] = { 24, 18, 57, 1369 },
			["Palapapa|nightslayer"] = { 10, 5, 18, 67 },
			["Yodead|nightslayer"] = { 10, 4, 75, 68 },
			["Doobmaxtwo|nightslayer"] = { 7, 6, -12, 96 },
			["Jarvilber|nightslayer"] = { 10, 3, -16, 1404 },
			["Shigekazu|nightslayer"] = { 7, 6, -13, 153 },
			["Triylz|nightslayer"] = { 7, 6, -13, 97 },
			["Wílleh|nightslayer"] = { 7, 6, -13, 153 },
			["Fáylaxp|nightslayer"] = { 7, 4, -34, 137 },
			["Summerbear|nightslayer"] = { 7, 3, -21, 159 },
			["Drïzz|nightslayer"] = { 5, 2, 28, 126 },
			["Taikkulol|nightslayer"] = { 5, 2, 7, 130 },
			["Hillarybankz|nightslayer"] = { 5, 1, 44, 207 },
			["Inyokid|nightslayer"] = { 5, 1, 44, 206 },
			["Sparqr|nightslayer"] = { 5, 1, 21, 838 },
			["Gzlol|dreamscythe"] = { 2, 0, 10, 1419 },
			["Dragoon|nightslayer"] = { 0, 1, -5, 159 },
		},
	},
}

