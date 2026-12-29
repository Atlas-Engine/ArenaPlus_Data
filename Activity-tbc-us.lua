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
	built = 1798563512,
	builtText = "2026-12-29 11:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Blueskies|dreamscythe"] = { 1, 1, 9, 279 },
			["Mastèrmind|nightslayer"] = { 1, 0, 10, 279 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 44, 31, 107, 421 },
			["Peachnut|nightslayer"] = { 44, 31, 107, 420 },
			["Grazmelkan|dreamscythe"] = { 21, 11, 78, 607 },
			["Quirkydomes|dreamscythe"] = { 21, 11, 80, 602 },
			["Gzlol|dreamscythe"] = { 14, 15, -113, 459 },
			["Lunyxd|nightslayer"] = { 20, 7, 113, 429 },
			["Psilocybé|nightslayer"] = { 20, 7, 37, 429 },
			["Möxie|dreamscythe"] = { 15, 7, 76, 459 },
			["Couchman|dreamscythe"] = { 14, 5, 37, 508 },
			["Kohhan|nightslayer"] = { 11, 6, 17, 608 },
			["Triyl|nightslayer"] = { 11, 6, 17, 459 },
			["Boombear|nightslayer"] = { 9, 4, 0, 529 },
			["Oppose|nightslayer"] = { 7, 6, 21, 673 },
			["Twangy|nightslayer"] = { 9, 4, 0, 544 },
			["Cresyda|dreamscythe"] = { 4, 6, 63, 710 },
			["Swackedx|dreamscythe"] = { 4, 6, -36, 639 },
			["Cornyxd|nightslayer"] = { 4, 5, -10, 663 },
			["Ynform|nightslayer"] = { 4, 5, -15, 663 },
			["Shigekazu|nightslayer"] = { 1, 4, -27, 596 },
			["Wílleh|nightslayer"] = { 1, 4, -27, 594 },
			["Cresyda|nightslayer"] = { 2, 1, -6, 685 },
			["Cypresscrew|nightslayer"] = { 3, 0, 12, 639 },
			["Illness|nightslayer"] = { 3, 0, 22, 639 },
			["Swåcked|nightslayer"] = { 2, 1, 17, 639 },
			["Blueskies|dreamscythe"] = { 1, 1, 9, 279 },
			["Clothfate|nightslayer"] = { 2, 0, 22, 459 },
			["Qantas|nightslayer"] = { 2, 0, 22, 490 },
			["Clothfaté|nightslayer"] = { 0, 1, -10, 522 },
			["Kasupi|nightslayer"] = { 0, 1, -12, 522 },
			["Mastèrmind|nightslayer"] = { 1, 0, 10, 279 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 44, 31, 107, 421 },
			["Peachnut|nightslayer"] = { 44, 31, 107, 420 },
			["Grazmelkan|dreamscythe"] = { 21, 11, 78, 607 },
			["Quirkydomes|dreamscythe"] = { 21, 11, 80, 602 },
			["Gzlol|dreamscythe"] = { 14, 15, -113, 459 },
			["Lunyxd|nightslayer"] = { 20, 7, 113, 429 },
			["Psilocybé|nightslayer"] = { 20, 7, 37, 429 },
			["Möxie|dreamscythe"] = { 15, 7, 76, 459 },
			["Oppose|nightslayer"] = { 13, 7, 51, 673 },
			["Couchman|dreamscythe"] = { 14, 5, 37, 508 },
			["Kohhan|nightslayer"] = { 11, 6, 17, 608 },
			["Triyl|nightslayer"] = { 11, 6, 17, 459 },
			["Palapapa|nightslayer"] = { 10, 5, 18, 727 },
			["Yodead|nightslayer"] = { 10, 4, 75, 728 },
			["Boombear|nightslayer"] = { 9, 4, 0, 529 },
			["Doobmaxtwo|nightslayer"] = { 7, 6, -12, 756 },
			["Triylz|nightslayer"] = { 7, 6, -13, 757 },
			["Twangy|nightslayer"] = { 9, 4, 0, 544 },
			["Shigekazu|nightslayer"] = { 3, 9, -69, 596 },
			["Wílleh|nightslayer"] = { 3, 9, -69, 594 },
			["Fáylaxp|nightslayer"] = { 7, 4, -34, 797 },
			["Cresyda|dreamscythe"] = { 4, 6, 63, 710 },
			["Summerbear|nightslayer"] = { 7, 3, -21, 819 },
			["Swackedx|dreamscythe"] = { 4, 6, -36, 639 },
			["Cornyxd|nightslayer"] = { 4, 5, -10, 663 },
			["Ynform|nightslayer"] = { 4, 5, -15, 663 },
			["Drïzz|nightslayer"] = { 5, 2, 28, 786 },
			["Taikkulol|nightslayer"] = { 5, 2, 7, 790 },
			["Hillarybankz|nightslayer"] = { 5, 1, 44, 867 },
			["Inyokid|nightslayer"] = { 5, 1, 44, 866 },
			["Cresyda|nightslayer"] = { 2, 1, -6, 685 },
			["Cypresscrew|nightslayer"] = { 3, 0, 12, 639 },
			["Illness|nightslayer"] = { 3, 0, 22, 639 },
			["Swåcked|nightslayer"] = { 2, 1, 17, 639 },
			["Blueskies|dreamscythe"] = { 1, 1, 9, 279 },
			["Clothfate|nightslayer"] = { 2, 0, 22, 459 },
			["Qantas|nightslayer"] = { 2, 0, 22, 490 },
			["Clothfaté|nightslayer"] = { 0, 1, -10, 522 },
			["Dragoon|nightslayer"] = { 0, 1, -5, 819 },
			["Kasupi|nightslayer"] = { 0, 1, -12, 522 },
			["Mastèrmind|nightslayer"] = { 1, 0, 10, 279 },
		},
	},
}

