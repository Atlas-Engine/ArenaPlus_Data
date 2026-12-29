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
	built = 1798549114,
	builtText = "2026-12-29 07:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Blueskies|dreamscythe"] = { 1, 1, 9, 39 },
			["Mastèrmind|nightslayer"] = { 1, 0, 10, 39 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Peachnut|nightslayer"] = { 4, 3, 22, 180 },
			["Blueskies|dreamscythe"] = { 1, 1, 9, 39 },
			["Mastèrmind|nightslayer"] = { 1, 0, 10, 39 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 19, 14, 65, 181 },
			["Peachnut|nightslayer"] = { 19, 14, 65, 180 },
			["Gzlol|dreamscythe"] = { 14, 15, -113, 219 },
			["Möxie|dreamscythe"] = { 15, 7, 76, 219 },
			["Lunyxd|nightslayer"] = { 17, 3, 107, 189 },
			["Psilocybé|nightslayer"] = { 17, 3, 63, 189 },
			["Couchman|dreamscythe"] = { 14, 5, 37, 268 },
			["Boombear|nightslayer"] = { 6, 4, -14, 289 },
			["Twangy|nightslayer"] = { 6, 4, -14, 304 },
			["Shigekazu|nightslayer"] = { 1, 4, -27, 356 },
			["Wílleh|nightslayer"] = { 1, 4, -27, 354 },
			["Blueskies|dreamscythe"] = { 1, 1, 9, 39 },
			["Clothfate|nightslayer"] = { 2, 0, 22, 219 },
			["Qantas|nightslayer"] = { 2, 0, 22, 250 },
			["Clothfaté|nightslayer"] = { 0, 1, -10, 282 },
			["Kasupi|nightslayer"] = { 0, 1, -12, 282 },
			["Mastèrmind|nightslayer"] = { 1, 0, 10, 39 },
			["Triyl|nightslayer"] = { 0, 1, -14, 219 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 44, 31, 107, 181 },
			["Peachnut|nightslayer"] = { 44, 31, 107, 180 },
			["Grazmelkan|dreamscythe"] = { 21, 11, 78, 368 },
			["Quirkydomes|dreamscythe"] = { 21, 11, 80, 362 },
			["Gzlol|dreamscythe"] = { 14, 15, -113, 219 },
			["Lunyxd|nightslayer"] = { 20, 7, 113, 189 },
			["Psilocybé|nightslayer"] = { 20, 7, 37, 189 },
			["Möxie|dreamscythe"] = { 15, 7, 76, 219 },
			["Couchman|dreamscythe"] = { 14, 5, 37, 268 },
			["Kohhan|nightslayer"] = { 11, 6, 17, 368 },
			["Triyl|nightslayer"] = { 11, 6, 17, 219 },
			["Oppose|nightslayer"] = { 8, 7, 24, 433 },
			["Palapapa|nightslayer"] = { 10, 5, 18, 487 },
			["Yodead|nightslayer"] = { 10, 4, 75, 488 },
			["Boombear|nightslayer"] = { 9, 4, 0, 289 },
			["Doobmaxtwo|nightslayer"] = { 7, 6, -12, 516 },
			["Triylz|nightslayer"] = { 7, 6, -13, 517 },
			["Twangy|nightslayer"] = { 9, 4, 0, 304 },
			["Shigekazu|nightslayer"] = { 3, 9, -69, 356 },
			["Wílleh|nightslayer"] = { 3, 9, -69, 354 },
			["Fáylaxp|nightslayer"] = { 7, 4, -34, 557 },
			["Cresyda|dreamscythe"] = { 4, 6, 63, 470 },
			["Summerbear|nightslayer"] = { 7, 3, -21, 579 },
			["Swackedx|dreamscythe"] = { 4, 6, -36, 399 },
			["Cornyxd|nightslayer"] = { 4, 5, -10, 423 },
			["Ynform|nightslayer"] = { 4, 5, -15, 423 },
			["Drïzz|nightslayer"] = { 5, 2, 28, 546 },
			["Taikkulol|nightslayer"] = { 5, 2, 7, 550 },
			["Hillarybankz|nightslayer"] = { 5, 1, 44, 627 },
			["Inyokid|nightslayer"] = { 5, 1, 44, 626 },
			["Cresyda|nightslayer"] = { 2, 1, -6, 445 },
			["Cypresscrew|nightslayer"] = { 3, 0, 12, 399 },
			["Illness|nightslayer"] = { 3, 0, 22, 399 },
			["Swåcked|nightslayer"] = { 2, 1, 17, 399 },
			["Blueskies|dreamscythe"] = { 1, 1, 9, 39 },
			["Clothfate|nightslayer"] = { 2, 0, 22, 219 },
			["Qantas|nightslayer"] = { 2, 0, 22, 250 },
			["Clothfaté|nightslayer"] = { 0, 1, -10, 282 },
			["Dragoon|nightslayer"] = { 0, 1, -5, 579 },
			["Kasupi|nightslayer"] = { 0, 1, -12, 282 },
			["Mastèrmind|nightslayer"] = { 1, 0, 10, 39 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 44, 31, 107, 181 },
			["Peachnut|nightslayer"] = { 44, 31, 107, 180 },
			["Grazmelkan|dreamscythe"] = { 21, 11, 78, 368 },
			["Quirkydomes|dreamscythe"] = { 21, 11, 80, 362 },
			["Gzlol|dreamscythe"] = { 14, 15, -113, 219 },
			["Lunyxd|nightslayer"] = { 20, 7, 113, 189 },
			["Psilocybé|nightslayer"] = { 20, 7, 37, 189 },
			["Möxie|dreamscythe"] = { 15, 7, 76, 219 },
			["Oppose|nightslayer"] = { 13, 7, 51, 433 },
			["Couchman|dreamscythe"] = { 14, 5, 37, 268 },
			["Kohhan|nightslayer"] = { 11, 6, 17, 368 },
			["Triyl|nightslayer"] = { 11, 6, 17, 219 },
			["Palapapa|nightslayer"] = { 10, 5, 18, 487 },
			["Yodead|nightslayer"] = { 10, 4, 75, 488 },
			["Boombear|nightslayer"] = { 9, 4, 0, 289 },
			["Doobmaxtwo|nightslayer"] = { 7, 6, -12, 516 },
			["Triylz|nightslayer"] = { 7, 6, -13, 517 },
			["Twangy|nightslayer"] = { 9, 4, 0, 304 },
			["Shigekazu|nightslayer"] = { 3, 9, -69, 356 },
			["Wílleh|nightslayer"] = { 3, 9, -69, 354 },
			["Fáylaxp|nightslayer"] = { 7, 4, -34, 557 },
			["Cresyda|dreamscythe"] = { 4, 6, 63, 470 },
			["Summerbear|nightslayer"] = { 7, 3, -21, 579 },
			["Swackedx|dreamscythe"] = { 4, 6, -36, 399 },
			["Cornyxd|nightslayer"] = { 4, 5, -10, 423 },
			["Ynform|nightslayer"] = { 4, 5, -15, 423 },
			["Drïzz|nightslayer"] = { 5, 2, 28, 546 },
			["Taikkulol|nightslayer"] = { 5, 2, 7, 550 },
			["Hillarybankz|nightslayer"] = { 5, 1, 44, 627 },
			["Inyokid|nightslayer"] = { 5, 1, 44, 626 },
			["Sparqr|nightslayer"] = { 5, 1, 21, 1258 },
			["Cresyda|nightslayer"] = { 2, 1, -6, 445 },
			["Cypresscrew|nightslayer"] = { 3, 0, 12, 399 },
			["Illness|nightslayer"] = { 3, 0, 22, 399 },
			["Swåcked|nightslayer"] = { 2, 1, 17, 399 },
			["Blueskies|dreamscythe"] = { 1, 1, 9, 39 },
			["Clothfate|nightslayer"] = { 2, 0, 22, 219 },
			["Qantas|nightslayer"] = { 2, 0, 22, 250 },
			["Clothfaté|nightslayer"] = { 0, 1, -10, 282 },
			["Dragoon|nightslayer"] = { 0, 1, -5, 579 },
			["Kasupi|nightslayer"] = { 0, 1, -12, 282 },
			["Mastèrmind|nightslayer"] = { 1, 0, 10, 39 },
		},
	},
}

