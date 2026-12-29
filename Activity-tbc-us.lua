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
	built = 1798541914,
	builtText = "2026-12-29 05:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Peachnut|nightslayer"] = { 4, 3, 22, 60 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 19, 14, 65, 61 },
			["Peachnut|nightslayer"] = { 19, 14, 65, 60 },
			["Gzlol|dreamscythe"] = { 14, 15, -113, 99 },
			["Möxie|dreamscythe"] = { 15, 7, 76, 99 },
			["Lunyxd|nightslayer"] = { 17, 3, 107, 69 },
			["Psilocybé|nightslayer"] = { 17, 3, 63, 69 },
			["Couchman|dreamscythe"] = { 14, 5, 37, 148 },
			["Boombear|nightslayer"] = { 6, 4, -14, 169 },
			["Clothfate|nightslayer"] = { 2, 0, 22, 99 },
			["Qantas|nightslayer"] = { 2, 0, 22, 130 },
			["Clothfaté|nightslayer"] = { 0, 1, -10, 162 },
			["Kasupi|nightslayer"] = { 0, 1, -12, 162 },
			["Triyl|nightslayer"] = { 0, 1, -14, 99 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 44, 31, 107, 61 },
			["Peachnut|nightslayer"] = { 44, 31, 107, 60 },
			["Grazmelkan|dreamscythe"] = { 21, 11, 78, 248 },
			["Quirkydomes|dreamscythe"] = { 21, 11, 80, 242 },
			["Gzlol|dreamscythe"] = { 14, 15, -113, 99 },
			["Lunyxd|nightslayer"] = { 20, 7, 113, 69 },
			["Psilocybé|nightslayer"] = { 20, 7, 37, 69 },
			["Möxie|dreamscythe"] = { 15, 7, 76, 99 },
			["Couchman|dreamscythe"] = { 14, 5, 37, 148 },
			["Kohhan|nightslayer"] = { 11, 6, 17, 248 },
			["Triyl|nightslayer"] = { 11, 6, 17, 99 },
			["Boombear|nightslayer"] = { 9, 4, 0, 169 },
			["Oppose|nightslayer"] = { 7, 6, 21, 313 },
			["Twangy|nightslayer"] = { 9, 4, 0, 184 },
			["Cresyda|dreamscythe"] = { 4, 6, 63, 350 },
			["Swackedx|dreamscythe"] = { 4, 6, -36, 279 },
			["Cornyxd|nightslayer"] = { 4, 5, -10, 303 },
			["Ynform|nightslayer"] = { 4, 5, -15, 303 },
			["Shigekazu|nightslayer"] = { 1, 4, -27, 236 },
			["Wílleh|nightslayer"] = { 1, 4, -27, 234 },
			["Cresyda|nightslayer"] = { 2, 1, -6, 325 },
			["Cypresscrew|nightslayer"] = { 3, 0, 12, 279 },
			["Illness|nightslayer"] = { 3, 0, 22, 279 },
			["Swåcked|nightslayer"] = { 2, 1, 17, 279 },
			["Clothfate|nightslayer"] = { 2, 0, 22, 99 },
			["Qantas|nightslayer"] = { 2, 0, 22, 130 },
			["Clothfaté|nightslayer"] = { 0, 1, -10, 162 },
			["Kasupi|nightslayer"] = { 0, 1, -12, 162 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 44, 31, 107, 61 },
			["Peachnut|nightslayer"] = { 44, 31, 107, 60 },
			["Grazmelkan|dreamscythe"] = { 21, 11, 78, 248 },
			["Quirkydomes|dreamscythe"] = { 21, 11, 80, 242 },
			["Gzlol|dreamscythe"] = { 14, 15, -113, 99 },
			["Lunyxd|nightslayer"] = { 20, 7, 113, 69 },
			["Psilocybé|nightslayer"] = { 20, 7, 37, 69 },
			["Möxie|dreamscythe"] = { 15, 7, 76, 99 },
			["Oppose|nightslayer"] = { 13, 7, 51, 313 },
			["Couchman|dreamscythe"] = { 14, 5, 37, 148 },
			["Kohhan|nightslayer"] = { 11, 6, 17, 248 },
			["Triyl|nightslayer"] = { 11, 6, 17, 99 },
			["Palapapa|nightslayer"] = { 10, 5, 18, 367 },
			["Yodead|nightslayer"] = { 10, 4, 75, 368 },
			["Boombear|nightslayer"] = { 9, 4, 0, 169 },
			["Doobmaxtwo|nightslayer"] = { 7, 6, -12, 396 },
			["Triylz|nightslayer"] = { 7, 6, -13, 397 },
			["Twangy|nightslayer"] = { 9, 4, 0, 184 },
			["Shigekazu|nightslayer"] = { 3, 9, -69, 236 },
			["Wílleh|nightslayer"] = { 3, 9, -69, 234 },
			["Fáylaxp|nightslayer"] = { 7, 4, -34, 437 },
			["Cresyda|dreamscythe"] = { 4, 6, 63, 350 },
			["Summerbear|nightslayer"] = { 7, 3, -21, 459 },
			["Swackedx|dreamscythe"] = { 4, 6, -36, 279 },
			["Cornyxd|nightslayer"] = { 4, 5, -10, 303 },
			["Ynform|nightslayer"] = { 4, 5, -15, 303 },
			["Drïzz|nightslayer"] = { 5, 2, 28, 426 },
			["Taikkulol|nightslayer"] = { 5, 2, 7, 430 },
			["Hillarybankz|nightslayer"] = { 5, 1, 44, 507 },
			["Inyokid|nightslayer"] = { 5, 1, 44, 506 },
			["Cresyda|nightslayer"] = { 2, 1, -6, 325 },
			["Cypresscrew|nightslayer"] = { 3, 0, 12, 279 },
			["Illness|nightslayer"] = { 3, 0, 22, 279 },
			["Swåcked|nightslayer"] = { 2, 1, 17, 279 },
			["Clothfate|nightslayer"] = { 2, 0, 22, 99 },
			["Qantas|nightslayer"] = { 2, 0, 22, 130 },
			["Clothfaté|nightslayer"] = { 0, 1, -10, 162 },
			["Dragoon|nightslayer"] = { 0, 1, -5, 459 },
			["Kasupi|nightslayer"] = { 0, 1, -12, 162 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 44, 31, 107, 61 },
			["Peachnut|nightslayer"] = { 44, 31, 107, 60 },
			["Grazmelkan|dreamscythe"] = { 21, 11, 78, 248 },
			["Quirkydomes|dreamscythe"] = { 21, 11, 80, 242 },
			["Gzlol|dreamscythe"] = { 14, 15, -113, 99 },
			["Lunyxd|nightslayer"] = { 20, 7, 113, 69 },
			["Psilocybé|nightslayer"] = { 20, 7, 37, 69 },
			["Möxie|dreamscythe"] = { 15, 7, 76, 99 },
			["Oppose|nightslayer"] = { 13, 7, 51, 313 },
			["Couchman|dreamscythe"] = { 14, 5, 37, 148 },
			["Kohhan|nightslayer"] = { 11, 6, 17, 248 },
			["Triyl|nightslayer"] = { 11, 6, 17, 99 },
			["Palapapa|nightslayer"] = { 10, 5, 18, 367 },
			["Yodead|nightslayer"] = { 10, 4, 75, 368 },
			["Boombear|nightslayer"] = { 9, 4, 0, 169 },
			["Doobmaxtwo|nightslayer"] = { 7, 6, -12, 396 },
			["Triylz|nightslayer"] = { 7, 6, -13, 397 },
			["Twangy|nightslayer"] = { 9, 4, 0, 184 },
			["Shigekazu|nightslayer"] = { 3, 9, -69, 236 },
			["Wílleh|nightslayer"] = { 3, 9, -69, 234 },
			["Fáylaxp|nightslayer"] = { 7, 4, -34, 437 },
			["Cresyda|dreamscythe"] = { 4, 6, 63, 350 },
			["Summerbear|nightslayer"] = { 7, 3, -21, 459 },
			["Swackedx|dreamscythe"] = { 4, 6, -36, 279 },
			["Cornyxd|nightslayer"] = { 4, 5, -10, 303 },
			["Ynform|nightslayer"] = { 4, 5, -15, 303 },
			["Drïzz|nightslayer"] = { 5, 2, 28, 426 },
			["Taikkulol|nightslayer"] = { 5, 2, 7, 430 },
			["Hillarybankz|nightslayer"] = { 5, 1, 44, 507 },
			["Inyokid|nightslayer"] = { 5, 1, 44, 506 },
			["Sparqr|nightslayer"] = { 5, 1, 21, 1138 },
			["Cresyda|nightslayer"] = { 2, 1, -6, 325 },
			["Cypresscrew|nightslayer"] = { 3, 0, 12, 279 },
			["Illness|nightslayer"] = { 3, 0, 22, 279 },
			["Swåcked|nightslayer"] = { 2, 1, 17, 279 },
			["Clothfate|nightslayer"] = { 2, 0, 22, 99 },
			["Qantas|nightslayer"] = { 2, 0, 22, 130 },
			["Clothfaté|nightslayer"] = { 0, 1, -10, 162 },
			["Dragoon|nightslayer"] = { 0, 1, -5, 459 },
			["Kasupi|nightslayer"] = { 0, 1, -12, 162 },
		},
	},
}

