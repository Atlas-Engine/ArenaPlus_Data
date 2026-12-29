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
	built = 1798552713,
	builtText = "2026-12-29 08:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Blueskies|dreamscythe"] = { 1, 1, 9, 99 },
			["Mastèrmind|nightslayer"] = { 1, 0, 10, 99 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 19, 14, 65, 241 },
			["Peachnut|nightslayer"] = { 19, 14, 65, 240 },
			["Gzlol|dreamscythe"] = { 14, 15, -113, 279 },
			["Möxie|dreamscythe"] = { 15, 7, 76, 279 },
			["Lunyxd|nightslayer"] = { 17, 3, 107, 249 },
			["Psilocybé|nightslayer"] = { 17, 3, 63, 249 },
			["Couchman|dreamscythe"] = { 14, 5, 37, 328 },
			["Boombear|nightslayer"] = { 6, 4, -14, 349 },
			["Blueskies|dreamscythe"] = { 1, 1, 9, 99 },
			["Clothfate|nightslayer"] = { 2, 0, 22, 279 },
			["Qantas|nightslayer"] = { 2, 0, 22, 310 },
			["Clothfaté|nightslayer"] = { 0, 1, -10, 342 },
			["Kasupi|nightslayer"] = { 0, 1, -12, 342 },
			["Mastèrmind|nightslayer"] = { 1, 0, 10, 99 },
			["Triyl|nightslayer"] = { 0, 1, -14, 279 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 44, 31, 107, 241 },
			["Peachnut|nightslayer"] = { 44, 31, 107, 240 },
			["Grazmelkan|dreamscythe"] = { 21, 11, 78, 427 },
			["Quirkydomes|dreamscythe"] = { 21, 11, 80, 422 },
			["Gzlol|dreamscythe"] = { 14, 15, -113, 279 },
			["Lunyxd|nightslayer"] = { 20, 7, 113, 249 },
			["Psilocybé|nightslayer"] = { 20, 7, 37, 249 },
			["Möxie|dreamscythe"] = { 15, 7, 76, 279 },
			["Couchman|dreamscythe"] = { 14, 5, 37, 328 },
			["Kohhan|nightslayer"] = { 11, 6, 17, 428 },
			["Triyl|nightslayer"] = { 11, 6, 17, 279 },
			["Oppose|nightslayer"] = { 8, 7, 24, 493 },
			["Palapapa|nightslayer"] = { 10, 5, 18, 547 },
			["Yodead|nightslayer"] = { 10, 4, 75, 548 },
			["Boombear|nightslayer"] = { 9, 4, 0, 349 },
			["Doobmaxtwo|nightslayer"] = { 7, 6, -12, 576 },
			["Triylz|nightslayer"] = { 7, 6, -13, 577 },
			["Twangy|nightslayer"] = { 9, 4, 0, 364 },
			["Shigekazu|nightslayer"] = { 3, 9, -69, 416 },
			["Wílleh|nightslayer"] = { 3, 9, -69, 414 },
			["Fáylaxp|nightslayer"] = { 7, 4, -34, 617 },
			["Cresyda|dreamscythe"] = { 4, 6, 63, 530 },
			["Summerbear|nightslayer"] = { 7, 3, -21, 639 },
			["Swackedx|dreamscythe"] = { 4, 6, -36, 459 },
			["Cornyxd|nightslayer"] = { 4, 5, -10, 483 },
			["Ynform|nightslayer"] = { 4, 5, -15, 483 },
			["Drïzz|nightslayer"] = { 5, 2, 28, 606 },
			["Taikkulol|nightslayer"] = { 5, 2, 7, 610 },
			["Hillarybankz|nightslayer"] = { 5, 1, 44, 687 },
			["Inyokid|nightslayer"] = { 5, 1, 44, 686 },
			["Cresyda|nightslayer"] = { 2, 1, -6, 505 },
			["Cypresscrew|nightslayer"] = { 3, 0, 12, 459 },
			["Illness|nightslayer"] = { 3, 0, 22, 459 },
			["Swåcked|nightslayer"] = { 2, 1, 17, 459 },
			["Blueskies|dreamscythe"] = { 1, 1, 9, 99 },
			["Clothfate|nightslayer"] = { 2, 0, 22, 279 },
			["Qantas|nightslayer"] = { 2, 0, 22, 310 },
			["Clothfaté|nightslayer"] = { 0, 1, -10, 342 },
			["Dragoon|nightslayer"] = { 0, 1, -5, 639 },
			["Kasupi|nightslayer"] = { 0, 1, -12, 342 },
			["Mastèrmind|nightslayer"] = { 1, 0, 10, 99 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 44, 31, 107, 241 },
			["Peachnut|nightslayer"] = { 44, 31, 107, 240 },
			["Grazmelkan|dreamscythe"] = { 21, 11, 78, 427 },
			["Quirkydomes|dreamscythe"] = { 21, 11, 80, 422 },
			["Gzlol|dreamscythe"] = { 14, 15, -113, 279 },
			["Lunyxd|nightslayer"] = { 20, 7, 113, 249 },
			["Psilocybé|nightslayer"] = { 20, 7, 37, 249 },
			["Möxie|dreamscythe"] = { 15, 7, 76, 279 },
			["Oppose|nightslayer"] = { 13, 7, 51, 493 },
			["Couchman|dreamscythe"] = { 14, 5, 37, 328 },
			["Kohhan|nightslayer"] = { 11, 6, 17, 428 },
			["Triyl|nightslayer"] = { 11, 6, 17, 279 },
			["Palapapa|nightslayer"] = { 10, 5, 18, 547 },
			["Yodead|nightslayer"] = { 10, 4, 75, 548 },
			["Boombear|nightslayer"] = { 9, 4, 0, 349 },
			["Doobmaxtwo|nightslayer"] = { 7, 6, -12, 576 },
			["Triylz|nightslayer"] = { 7, 6, -13, 577 },
			["Twangy|nightslayer"] = { 9, 4, 0, 364 },
			["Shigekazu|nightslayer"] = { 3, 9, -69, 416 },
			["Wílleh|nightslayer"] = { 3, 9, -69, 414 },
			["Fáylaxp|nightslayer"] = { 7, 4, -34, 617 },
			["Cresyda|dreamscythe"] = { 4, 6, 63, 530 },
			["Summerbear|nightslayer"] = { 7, 3, -21, 639 },
			["Swackedx|dreamscythe"] = { 4, 6, -36, 459 },
			["Cornyxd|nightslayer"] = { 4, 5, -10, 483 },
			["Ynform|nightslayer"] = { 4, 5, -15, 483 },
			["Drïzz|nightslayer"] = { 5, 2, 28, 606 },
			["Taikkulol|nightslayer"] = { 5, 2, 7, 610 },
			["Hillarybankz|nightslayer"] = { 5, 1, 44, 687 },
			["Inyokid|nightslayer"] = { 5, 1, 44, 686 },
			["Sparqr|nightslayer"] = { 5, 1, 21, 1318 },
			["Cresyda|nightslayer"] = { 2, 1, -6, 505 },
			["Cypresscrew|nightslayer"] = { 3, 0, 12, 459 },
			["Illness|nightslayer"] = { 3, 0, 22, 459 },
			["Swåcked|nightslayer"] = { 2, 1, 17, 459 },
			["Blueskies|dreamscythe"] = { 1, 1, 9, 99 },
			["Clothfate|nightslayer"] = { 2, 0, 22, 279 },
			["Qantas|nightslayer"] = { 2, 0, 22, 310 },
			["Clothfaté|nightslayer"] = { 0, 1, -10, 342 },
			["Dragoon|nightslayer"] = { 0, 1, -5, 639 },
			["Kasupi|nightslayer"] = { 0, 1, -12, 342 },
			["Mastèrmind|nightslayer"] = { 1, 0, 10, 99 },
		},
	},
}

