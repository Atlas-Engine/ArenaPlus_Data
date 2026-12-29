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
	built = 1798531112,
	builtText = "2026-12-29 02:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Shigekazu|nightslayer"] = { 1, 4, -27, 56 },
			["Wílleh|nightslayer"] = { 1, 4, -27, 54 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 25, 17, 42, 99 },
			["Peachnut|nightslayer"] = { 25, 17, 42, 99 },
			["Grazmelkan|dreamscythe"] = { 21, 11, 78, 67 },
			["Quirkydomes|dreamscythe"] = { 21, 11, 80, 62 },
			["Faeriejane|nightslayer"] = { 21, 10, 36, 98 },
			["Kohhan|nightslayer"] = { 11, 6, 17, 68 },
			["Triyl|nightslayer"] = { 11, 5, 31, 99 },
			["Oppose|nightslayer"] = { 7, 6, 21, 133 },
			["Cresyda|dreamscythe"] = { 4, 6, 63, 170 },
			["Swackedx|dreamscythe"] = { 4, 6, -36, 99 },
			["Cornyxd|nightslayer"] = { 4, 5, -10, 123 },
			["Ynform|nightslayer"] = { 4, 5, -15, 123 },
			["Lunyxd|nightslayer"] = { 3, 4, 6, 99 },
			["Psilocybé|nightslayer"] = { 3, 4, -26, 99 },
			["Shigekazu|nightslayer"] = { 1, 4, -27, 56 },
			["Wílleh|nightslayer"] = { 1, 4, -27, 54 },
			["Boombear|nightslayer"] = { 3, 0, 14, 99 },
			["Cresyda|nightslayer"] = { 2, 1, -6, 145 },
			["Cypresscrew|nightslayer"] = { 3, 0, 12, 99 },
			["Illness|nightslayer"] = { 3, 0, 22, 99 },
			["Swåcked|nightslayer"] = { 2, 1, 17, 99 },
			["Twangy|nightslayer"] = { 3, 0, 14, 99 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 25, 17, 42, 99 },
			["Peachnut|nightslayer"] = { 25, 17, 42, 99 },
			["Grazmelkan|dreamscythe"] = { 21, 11, 78, 67 },
			["Quirkydomes|dreamscythe"] = { 21, 11, 80, 62 },
			["Faeriejane|nightslayer"] = { 21, 10, 36, 98 },
			["Kohhan|nightslayer"] = { 11, 6, 17, 68 },
			["Triyl|nightslayer"] = { 11, 5, 31, 99 },
			["Oppose|nightslayer"] = { 8, 7, 24, 133 },
			["Palapapa|nightslayer"] = { 10, 5, 18, 187 },
			["Yodead|nightslayer"] = { 10, 4, 75, 188 },
			["Doobmaxtwo|nightslayer"] = { 7, 6, -12, 216 },
			["Triylz|nightslayer"] = { 7, 6, -13, 217 },
			["Shigekazu|nightslayer"] = { 3, 9, -69, 56 },
			["Wílleh|nightslayer"] = { 3, 9, -69, 54 },
			["Fáylaxp|nightslayer"] = { 7, 4, -34, 257 },
			["Cresyda|dreamscythe"] = { 4, 6, 63, 170 },
			["Summerbear|nightslayer"] = { 7, 3, -21, 279 },
			["Swackedx|dreamscythe"] = { 4, 6, -36, 99 },
			["Cornyxd|nightslayer"] = { 4, 5, -10, 123 },
			["Ynform|nightslayer"] = { 4, 5, -15, 123 },
			["Drïzz|nightslayer"] = { 5, 2, 28, 246 },
			["Lunyxd|nightslayer"] = { 3, 4, 6, 99 },
			["Psilocybé|nightslayer"] = { 3, 4, -26, 99 },
			["Taikkulol|nightslayer"] = { 5, 2, 7, 250 },
			["Hillarybankz|nightslayer"] = { 5, 1, 44, 327 },
			["Inyokid|nightslayer"] = { 5, 1, 44, 326 },
			["Boombear|nightslayer"] = { 3, 0, 14, 99 },
			["Cresyda|nightslayer"] = { 2, 1, -6, 145 },
			["Cypresscrew|nightslayer"] = { 3, 0, 12, 99 },
			["Illness|nightslayer"] = { 3, 0, 22, 99 },
			["Swåcked|nightslayer"] = { 2, 1, 17, 99 },
			["Twangy|nightslayer"] = { 3, 0, 14, 99 },
			["Dragoon|nightslayer"] = { 0, 1, -5, 279 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 25, 17, 42, 99 },
			["Peachnut|nightslayer"] = { 25, 17, 42, 99 },
			["Grazmelkan|dreamscythe"] = { 21, 11, 78, 67 },
			["Quirkydomes|dreamscythe"] = { 21, 11, 80, 62 },
			["Faeriejane|nightslayer"] = { 21, 10, 36, 98 },
			["Oppose|nightslayer"] = { 13, 7, 51, 133 },
			["Kohhan|nightslayer"] = { 11, 6, 17, 68 },
			["Triyl|nightslayer"] = { 11, 5, 31, 99 },
			["Palapapa|nightslayer"] = { 10, 5, 18, 187 },
			["Yodead|nightslayer"] = { 10, 4, 75, 188 },
			["Doobmaxtwo|nightslayer"] = { 7, 6, -12, 216 },
			["Triylz|nightslayer"] = { 7, 6, -13, 217 },
			["Shigekazu|nightslayer"] = { 3, 9, -69, 56 },
			["Wílleh|nightslayer"] = { 3, 9, -69, 54 },
			["Fáylaxp|nightslayer"] = { 7, 4, -34, 257 },
			["Cresyda|dreamscythe"] = { 4, 6, 63, 170 },
			["Summerbear|nightslayer"] = { 7, 3, -21, 279 },
			["Swackedx|dreamscythe"] = { 4, 6, -36, 99 },
			["Cornyxd|nightslayer"] = { 4, 5, -10, 123 },
			["Ynform|nightslayer"] = { 4, 5, -15, 123 },
			["Drïzz|nightslayer"] = { 5, 2, 28, 246 },
			["Lunyxd|nightslayer"] = { 3, 4, 6, 99 },
			["Psilocybé|nightslayer"] = { 3, 4, -26, 99 },
			["Taikkulol|nightslayer"] = { 5, 2, 7, 250 },
			["Hillarybankz|nightslayer"] = { 5, 1, 44, 327 },
			["Inyokid|nightslayer"] = { 5, 1, 44, 326 },
			["Boombear|nightslayer"] = { 3, 0, 14, 99 },
			["Cresyda|nightslayer"] = { 2, 1, -6, 145 },
			["Cypresscrew|nightslayer"] = { 3, 0, 12, 99 },
			["Illness|nightslayer"] = { 3, 0, 22, 99 },
			["Swåcked|nightslayer"] = { 2, 1, 17, 99 },
			["Twangy|nightslayer"] = { 3, 0, 14, 99 },
			["Dragoon|nightslayer"] = { 0, 1, -5, 279 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 40, 26, 83, 99 },
			["Peachnut|nightslayer"] = { 40, 26, 83, 99 },
			["Grazmelkan|dreamscythe"] = { 21, 11, 78, 67 },
			["Quirkydomes|dreamscythe"] = { 21, 11, 80, 62 },
			["Faeriejane|nightslayer"] = { 21, 10, 36, 98 },
			["Oppose|nightslayer"] = { 13, 7, 51, 133 },
			["Kohhan|nightslayer"] = { 11, 6, 17, 68 },
			["Triyl|nightslayer"] = { 11, 5, 31, 99 },
			["Palapapa|nightslayer"] = { 10, 5, 18, 187 },
			["Yodead|nightslayer"] = { 10, 4, 75, 188 },
			["Doobmaxtwo|nightslayer"] = { 7, 6, -12, 216 },
			["Triylz|nightslayer"] = { 7, 6, -13, 217 },
			["Shigekazu|nightslayer"] = { 3, 9, -69, 56 },
			["Wílleh|nightslayer"] = { 3, 9, -69, 54 },
			["Fáylaxp|nightslayer"] = { 7, 4, -34, 257 },
			["Cresyda|dreamscythe"] = { 4, 6, 63, 170 },
			["Summerbear|nightslayer"] = { 7, 3, -21, 279 },
			["Swackedx|dreamscythe"] = { 4, 6, -36, 99 },
			["Cornyxd|nightslayer"] = { 4, 5, -10, 123 },
			["Ynform|nightslayer"] = { 4, 5, -15, 123 },
			["Drïzz|nightslayer"] = { 5, 2, 28, 246 },
			["Lunyxd|nightslayer"] = { 3, 4, 6, 99 },
			["Psilocybé|nightslayer"] = { 3, 4, -26, 99 },
			["Taikkulol|nightslayer"] = { 5, 2, 7, 250 },
			["Hillarybankz|nightslayer"] = { 5, 1, 44, 327 },
			["Inyokid|nightslayer"] = { 5, 1, 44, 326 },
			["Sparqr|nightslayer"] = { 5, 1, 21, 958 },
			["Boombear|nightslayer"] = { 3, 0, 14, 99 },
			["Cresyda|nightslayer"] = { 2, 1, -6, 145 },
			["Cypresscrew|nightslayer"] = { 3, 0, 12, 99 },
			["Illness|nightslayer"] = { 3, 0, 22, 99 },
			["Swåcked|nightslayer"] = { 2, 1, 17, 99 },
			["Twangy|nightslayer"] = { 3, 0, 14, 99 },
			["Dragoon|nightslayer"] = { 0, 1, -5, 279 },
		},
	},
}

