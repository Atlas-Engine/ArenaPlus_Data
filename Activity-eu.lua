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

ns.ACTIVITY_BY_REGION["eu"] = {
	built = 1796202034,
	builtText = "2026-12-02 04:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Grumpyolbaby|shekzeer"] = { 14, 11, 44, 408 },
			["Savexx|shekzeer"] = { 8, 10, -13, 477 },
			["Doublecheese|shekzeer"] = { 6, 11, -84, 603 },
			["Ithildrin|mirage-raceway"] = { 4, 12, -41, 408 },
			["Abdiwallahi|shekzeer"] = { 8, 6, 129, 588 },
			["Hopedieslast|shekzeer"] = { 6, 5, 30, 408 },
			["Bakomba|shekzeer"] = { 5, 5, 24, 658 },
			["Flárín|shekzeer"] = { 5, 5, 43, 654 },
			["Xpa|everlook"] = { 1, 9, -85, 696 },
			["ßonnießlue|shekzeer"] = { 9, 0, 35, 588 },
			["Yhwatch|shekzeer"] = { 9, 0, 38, 588 },
			["Rainbôwrider|shekzeer"] = { 3, 5, -9, 680 },
			["Sumtinrother|shekzeer"] = { 3, 5, -9, 680 },
			["Brazqrx|shekzeer"] = { 4, 3, 10, 687 },
			["Ivonsa|garalon"] = { 4, 3, 31, 689 },
			["Satåna|garalon"] = { 7, 0, 47, 646 },
			["Vrctx|shekzeer"] = { 7, 0, 47, 646 },
			["Batix|shekzeer"] = { 1, 5, -11, 636 },
			["Frannkytv|shekzeer"] = { 4, 2, 31, 658 },
			["Gitrdone|shekzeer"] = { 2, 2, 8, 645 },
			["Rainbowrïder|shekzeer"] = { 2, 2, 8, 645 },
			["Betix|shekzeer"] = { 0, 2, -10, 588 },
			["Dopeboyxd|shekzeer"] = { 0, 2, 0, 588 },
			["Idontflinch|garalon"] = { 2, 0, 19, 588 },
			["Kream|shekzeer"] = { 1, 1, 7, 460 },
			["Nohealingyou|shekzeer"] = { 0, 2, 0, 588 },
			["Tilirao|mirage-raceway"] = { 0, 2, -3, 408 },
			["Cavitas|everlook"] = { 0, 1, -10, 690 },
			["Commitment|shekzeer"] = { 0, 1, -9, 646 },
			["Madapasaax|shekzeer"] = { 1, 0, 5, 588 },
			["Xuen|everlook"] = { 0, 1, -9, 588 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ithildrin|mirage-raceway"] = { 17, 21, 33, 408 },
			["Grumpyolbaby|shekzeer"] = { 18, 14, 44, 408 },
			["Savexx|shekzeer"] = { 13, 18, -25, 477 },
			["Aquohard|shekzeer"] = { 8, 16, 39, 808 },
			["Hanteryaga|shekzeer"] = { 8, 16, 39, 768 },
			["Hopedieslast|shekzeer"] = { 10, 8, 42, 408 },
			["ßonnießlue|shekzeer"] = { 13, 5, 12, 588 },
			["Yhwatch|shekzeer"] = { 13, 5, 19, 588 },
			["Doublecheese|shekzeer"] = { 6, 11, -84, 603 },
			["Abdiwallahi|shekzeer"] = { 8, 6, 129, 588 },
			["Brazqr|shekzeer"] = { 10, 4, 33, 748 },
			["Frannkytv|shekzeer"] = { 7, 6, 28, 658 },
			["Taillung|shekzeer"] = { 11, 2, 30, 757 },
			["Bakomba|shekzeer"] = { 7, 5, 28, 658 },
			["Flárín|shekzeer"] = { 7, 5, 47, 654 },
			["ßlinkd|shekzeer"] = { 8, 4, 33, 748 },
			["Tastemydmg|shekzeer"] = { 6, 6, 17, 836 },
			["Tyralíon|shekzeer"] = { 6, 6, 17, 836 },
			["Xpa|everlook"] = { 1, 9, -85, 696 },
			["Madapasaax|shekzeer"] = { 6, 2, 27, 588 },
			["Madaurmada|shekzeer"] = { 5, 3, -50, 948 },
			["Rainbôwrider|shekzeer"] = { 3, 5, -9, 680 },
			["Sumtinrother|shekzeer"] = { 3, 5, -9, 680 },
			["Batix|shekzeer"] = { 1, 6, -19, 636 },
			["Brazqrx|shekzeer"] = { 4, 3, 10, 687 },
			["Ivonsa|garalon"] = { 4, 3, 31, 689 },
			["Kream|shekzeer"] = { 4, 3, 53, 460 },
			["Makkezi|shekzeer"] = { 1, 6, -13, 863 },
			["Satåna|garalon"] = { 7, 0, 47, 646 },
			["Vrctx|shekzeer"] = { 7, 0, 47, 646 },
			["Ziggemaster|shekzeer"] = { 1, 6, -11, 863 },
			["Dopeboyxd|shekzeer"] = { 2, 3, 44, 588 },
			["Kakalocko|shekzeer"] = { 2, 3, 7, 768 },
			["Madaurpapa|shekzeer"] = { 5, 0, 21, 768 },
			["Nightstream|hoptallus"] = { 2, 3, 9, 768 },
			["Pizzapizza|shekzeer"] = { 2, 3, -9, 772 },
			["Prayzthebozz|everlook"] = { 1, 4, 19, 730 },
			["Yezze|garalon"] = { 1, 4, -32, 731 },
			["Btix|shekzeer"] = { 1, 3, 21, 785 },
			["Gitrdone|shekzeer"] = { 2, 2, 8, 645 },
			["Heallnah|shekzeer"] = { 0, 4, -33, 826 },
			["Rainbowrïder|shekzeer"] = { 2, 2, 8, 645 },
			["Enjoybro|shekzeer"] = { 1, 2, 8, 747 },
			["Katkota|shekzeer"] = { 3, 0, 33, 768 },
			["Betix|shekzeer"] = { 0, 2, -10, 588 },
			["Crazyskiill|shekzeer"] = { 0, 2, -2, 1096 },
			["Idontflinch|garalon"] = { 2, 0, 19, 588 },
			["Nohealingyou|shekzeer"] = { 0, 2, 0, 588 },
			["Srtwhippa|everlook"] = { 2, 0, 25, 730 },
			["Tilirao|mirage-raceway"] = { 0, 2, -3, 408 },
			["Cavitas|everlook"] = { 0, 1, -10, 690 },
			["Commitment|shekzeer"] = { 0, 1, -9, 646 },
			["Orestis|norushen"] = { 0, 1, -2, 947 },
			["Xuen|everlook"] = { 0, 1, -9, 588 },
		},
		[2] = {
			["Holylax|garalon"] = { 8, 1, 30, 948 },
			["Гаррош|flamegor"] = { 8, 1, 36, 948 },
			["Gnomitta|hoptallus"] = { 0, 8, 0, 930 },
			["Screwella|firemaw"] = { 0, 8, 0, 948 },
			["Lazinka|norushen"] = { 6, 1, 23, 948 },
			["Skorpiys|norushen"] = { 2, 0, 8, 948 },
			["Derxibro|shekzeer"] = { 1, 0, 4, 975 },
			["Savexx|shekzeer"] = { 1, 0, 4, 966 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 975 },
		},
	},
}

