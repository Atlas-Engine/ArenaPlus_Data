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
	built = 1798545513,
	builtText = "2026-12-29 06:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 19, 14, 65, 121 },
			["Peachnut|nightslayer"] = { 19, 14, 65, 120 },
			["Gzlol|dreamscythe"] = { 14, 15, -113, 159 },
			["Möxie|dreamscythe"] = { 15, 7, 76, 159 },
			["Lunyxd|nightslayer"] = { 17, 3, 107, 129 },
			["Psilocybé|nightslayer"] = { 17, 3, 63, 129 },
			["Clothfate|nightslayer"] = { 2, 0, 22, 159 },
			["Triyl|nightslayer"] = { 0, 1, -14, 159 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 44, 31, 107, 121 },
			["Peachnut|nightslayer"] = { 44, 31, 107, 120 },
			["Grazmelkan|dreamscythe"] = { 21, 11, 78, 307 },
			["Quirkydomes|dreamscythe"] = { 21, 11, 80, 302 },
			["Gzlol|dreamscythe"] = { 14, 15, -113, 159 },
			["Lunyxd|nightslayer"] = { 20, 7, 113, 129 },
			["Psilocybé|nightslayer"] = { 20, 7, 37, 129 },
			["Möxie|dreamscythe"] = { 15, 7, 76, 159 },
			["Couchman|dreamscythe"] = { 14, 5, 37, 208 },
			["Kohhan|nightslayer"] = { 11, 6, 17, 308 },
			["Triyl|nightslayer"] = { 11, 6, 17, 159 },
			["Boombear|nightslayer"] = { 9, 4, 0, 229 },
			["Twangy|nightslayer"] = { 9, 4, 0, 244 },
			["Swackedx|dreamscythe"] = { 4, 6, -36, 339 },
			["Shigekazu|nightslayer"] = { 1, 4, -27, 296 },
			["Wílleh|nightslayer"] = { 1, 4, -27, 294 },
			["Cypresscrew|nightslayer"] = { 3, 0, 12, 339 },
			["Illness|nightslayer"] = { 3, 0, 22, 339 },
			["Swåcked|nightslayer"] = { 2, 1, 17, 339 },
			["Clothfate|nightslayer"] = { 2, 0, 22, 159 },
			["Qantas|nightslayer"] = { 2, 0, 22, 190 },
			["Clothfaté|nightslayer"] = { 0, 1, -10, 222 },
			["Kasupi|nightslayer"] = { 0, 1, -12, 222 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 44, 31, 107, 121 },
			["Peachnut|nightslayer"] = { 44, 31, 107, 120 },
			["Grazmelkan|dreamscythe"] = { 21, 11, 78, 307 },
			["Quirkydomes|dreamscythe"] = { 21, 11, 80, 302 },
			["Gzlol|dreamscythe"] = { 14, 15, -113, 159 },
			["Lunyxd|nightslayer"] = { 20, 7, 113, 129 },
			["Psilocybé|nightslayer"] = { 20, 7, 37, 129 },
			["Möxie|dreamscythe"] = { 15, 7, 76, 159 },
			["Oppose|nightslayer"] = { 13, 7, 51, 373 },
			["Couchman|dreamscythe"] = { 14, 5, 37, 208 },
			["Kohhan|nightslayer"] = { 11, 6, 17, 308 },
			["Triyl|nightslayer"] = { 11, 6, 17, 159 },
			["Palapapa|nightslayer"] = { 10, 5, 18, 427 },
			["Yodead|nightslayer"] = { 10, 4, 75, 428 },
			["Boombear|nightslayer"] = { 9, 4, 0, 229 },
			["Doobmaxtwo|nightslayer"] = { 7, 6, -12, 456 },
			["Triylz|nightslayer"] = { 7, 6, -13, 457 },
			["Twangy|nightslayer"] = { 9, 4, 0, 244 },
			["Shigekazu|nightslayer"] = { 3, 9, -69, 296 },
			["Wílleh|nightslayer"] = { 3, 9, -69, 294 },
			["Fáylaxp|nightslayer"] = { 7, 4, -34, 497 },
			["Cresyda|dreamscythe"] = { 4, 6, 63, 410 },
			["Summerbear|nightslayer"] = { 7, 3, -21, 519 },
			["Swackedx|dreamscythe"] = { 4, 6, -36, 339 },
			["Cornyxd|nightslayer"] = { 4, 5, -10, 363 },
			["Ynform|nightslayer"] = { 4, 5, -15, 363 },
			["Drïzz|nightslayer"] = { 5, 2, 28, 486 },
			["Taikkulol|nightslayer"] = { 5, 2, 7, 490 },
			["Hillarybankz|nightslayer"] = { 5, 1, 44, 567 },
			["Inyokid|nightslayer"] = { 5, 1, 44, 566 },
			["Cresyda|nightslayer"] = { 2, 1, -6, 385 },
			["Cypresscrew|nightslayer"] = { 3, 0, 12, 339 },
			["Illness|nightslayer"] = { 3, 0, 22, 339 },
			["Swåcked|nightslayer"] = { 2, 1, 17, 339 },
			["Clothfate|nightslayer"] = { 2, 0, 22, 159 },
			["Qantas|nightslayer"] = { 2, 0, 22, 190 },
			["Clothfaté|nightslayer"] = { 0, 1, -10, 222 },
			["Dragoon|nightslayer"] = { 0, 1, -5, 519 },
			["Kasupi|nightslayer"] = { 0, 1, -12, 222 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 44, 31, 107, 121 },
			["Peachnut|nightslayer"] = { 44, 31, 107, 120 },
			["Grazmelkan|dreamscythe"] = { 21, 11, 78, 307 },
			["Quirkydomes|dreamscythe"] = { 21, 11, 80, 302 },
			["Gzlol|dreamscythe"] = { 14, 15, -113, 159 },
			["Lunyxd|nightslayer"] = { 20, 7, 113, 129 },
			["Psilocybé|nightslayer"] = { 20, 7, 37, 129 },
			["Möxie|dreamscythe"] = { 15, 7, 76, 159 },
			["Oppose|nightslayer"] = { 13, 7, 51, 373 },
			["Couchman|dreamscythe"] = { 14, 5, 37, 208 },
			["Kohhan|nightslayer"] = { 11, 6, 17, 308 },
			["Triyl|nightslayer"] = { 11, 6, 17, 159 },
			["Palapapa|nightslayer"] = { 10, 5, 18, 427 },
			["Yodead|nightslayer"] = { 10, 4, 75, 428 },
			["Boombear|nightslayer"] = { 9, 4, 0, 229 },
			["Doobmaxtwo|nightslayer"] = { 7, 6, -12, 456 },
			["Triylz|nightslayer"] = { 7, 6, -13, 457 },
			["Twangy|nightslayer"] = { 9, 4, 0, 244 },
			["Shigekazu|nightslayer"] = { 3, 9, -69, 296 },
			["Wílleh|nightslayer"] = { 3, 9, -69, 294 },
			["Fáylaxp|nightslayer"] = { 7, 4, -34, 497 },
			["Cresyda|dreamscythe"] = { 4, 6, 63, 410 },
			["Summerbear|nightslayer"] = { 7, 3, -21, 519 },
			["Swackedx|dreamscythe"] = { 4, 6, -36, 339 },
			["Cornyxd|nightslayer"] = { 4, 5, -10, 363 },
			["Ynform|nightslayer"] = { 4, 5, -15, 363 },
			["Drïzz|nightslayer"] = { 5, 2, 28, 486 },
			["Taikkulol|nightslayer"] = { 5, 2, 7, 490 },
			["Hillarybankz|nightslayer"] = { 5, 1, 44, 567 },
			["Inyokid|nightslayer"] = { 5, 1, 44, 566 },
			["Sparqr|nightslayer"] = { 5, 1, 21, 1198 },
			["Cresyda|nightslayer"] = { 2, 1, -6, 385 },
			["Cypresscrew|nightslayer"] = { 3, 0, 12, 339 },
			["Illness|nightslayer"] = { 3, 0, 22, 339 },
			["Swåcked|nightslayer"] = { 2, 1, 17, 339 },
			["Clothfate|nightslayer"] = { 2, 0, 22, 159 },
			["Qantas|nightslayer"] = { 2, 0, 22, 190 },
			["Clothfaté|nightslayer"] = { 0, 1, -10, 222 },
			["Dragoon|nightslayer"] = { 0, 1, -5, 519 },
			["Kasupi|nightslayer"] = { 0, 1, -12, 222 },
		},
	},
}

