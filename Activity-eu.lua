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
	built = 1796205625,
	builtText = "2026-12-02 05:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Grumpyolbaby|shekzeer"] = { 14, 11, 44, 467 },
			["Doublecheese|shekzeer"] = { 6, 11, -84, 662 },
			["Ithildrin|mirage-raceway"] = { 4, 12, -41, 467 },
			["Abdiwallahi|shekzeer"] = { 8, 6, 129, 647 },
			["Savexx|shekzeer"] = { 4, 8, -36, 536 },
			["Hopedieslast|shekzeer"] = { 6, 5, 30, 467 },
			["Bakomba|shekzeer"] = { 5, 5, 24, 718 },
			["Flárín|shekzeer"] = { 5, 5, 43, 713 },
			["Batix|shekzeer"] = { 1, 5, -11, 696 },
			["Frannkytv|shekzeer"] = { 4, 2, 31, 718 },
			["ßonnießlue|shekzeer"] = { 6, 0, 18, 647 },
			["Yhwatch|shekzeer"] = { 6, 0, 21, 647 },
			["Gitrdone|shekzeer"] = { 2, 2, 8, 705 },
			["Rainbowrïder|shekzeer"] = { 2, 2, 8, 705 },
			["Satåna|garalon"] = { 3, 0, 14, 706 },
			["Vrctx|shekzeer"] = { 3, 0, 14, 706 },
			["Betix|shekzeer"] = { 0, 2, -10, 647 },
			["Dopeboyxd|shekzeer"] = { 0, 2, 0, 647 },
			["Idontflinch|garalon"] = { 2, 0, 19, 647 },
			["Kream|shekzeer"] = { 1, 1, 7, 520 },
			["Nohealingyou|shekzeer"] = { 0, 2, 0, 647 },
			["Tilirao|mirage-raceway"] = { 0, 2, -3, 467 },
			["Commitment|shekzeer"] = { 0, 1, -9, 706 },
			["Madapasaax|shekzeer"] = { 1, 0, 5, 647 },
			["Xuen|everlook"] = { 0, 1, -9, 647 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ithildrin|mirage-raceway"] = { 17, 21, 33, 467 },
			["Grumpyolbaby|shekzeer"] = { 18, 14, 44, 467 },
			["Savexx|shekzeer"] = { 13, 18, -25, 536 },
			["Aquohard|shekzeer"] = { 8, 16, 39, 868 },
			["Hanteryaga|shekzeer"] = { 8, 16, 39, 827 },
			["Hopedieslast|shekzeer"] = { 10, 8, 42, 467 },
			["ßonnießlue|shekzeer"] = { 13, 5, 12, 647 },
			["Yhwatch|shekzeer"] = { 13, 5, 19, 647 },
			["Doublecheese|shekzeer"] = { 6, 11, -84, 662 },
			["Abdiwallahi|shekzeer"] = { 8, 6, 129, 647 },
			["Brazqr|shekzeer"] = { 10, 4, 33, 808 },
			["Frannkytv|shekzeer"] = { 7, 6, 28, 718 },
			["Taillung|shekzeer"] = { 11, 2, 30, 817 },
			["Bakomba|shekzeer"] = { 7, 5, 28, 718 },
			["Flárín|shekzeer"] = { 7, 5, 47, 713 },
			["ßlinkd|shekzeer"] = { 8, 4, 33, 808 },
			["Tastemydmg|shekzeer"] = { 6, 6, 17, 896 },
			["Tyralíon|shekzeer"] = { 6, 6, 17, 896 },
			["Xpa|everlook"] = { 1, 9, -85, 756 },
			["Madapasaax|shekzeer"] = { 6, 2, 27, 647 },
			["Madaurmada|shekzeer"] = { 5, 3, -50, 1007 },
			["Rainbôwrider|shekzeer"] = { 3, 5, -9, 740 },
			["Sumtinrother|shekzeer"] = { 3, 5, -9, 740 },
			["Batix|shekzeer"] = { 1, 6, -19, 696 },
			["Brazqrx|shekzeer"] = { 4, 3, 10, 747 },
			["Ivonsa|garalon"] = { 4, 3, 31, 748 },
			["Kream|shekzeer"] = { 4, 3, 53, 520 },
			["Makkezi|shekzeer"] = { 1, 6, -13, 923 },
			["Satåna|garalon"] = { 7, 0, 47, 706 },
			["Vrctx|shekzeer"] = { 7, 0, 47, 706 },
			["Ziggemaster|shekzeer"] = { 1, 6, -11, 923 },
			["Dopeboyxd|shekzeer"] = { 2, 3, 44, 647 },
			["Kakalocko|shekzeer"] = { 2, 3, 7, 827 },
			["Madaurpapa|shekzeer"] = { 5, 0, 21, 827 },
			["Nightstream|hoptallus"] = { 2, 3, 9, 827 },
			["Pizzapizza|shekzeer"] = { 2, 3, -9, 832 },
			["Prayzthebozz|everlook"] = { 1, 4, 19, 790 },
			["Yezze|garalon"] = { 1, 4, -32, 791 },
			["Btix|shekzeer"] = { 1, 3, 21, 845 },
			["Gitrdone|shekzeer"] = { 2, 2, 8, 705 },
			["Heallnah|shekzeer"] = { 0, 4, -33, 886 },
			["Rainbowrïder|shekzeer"] = { 2, 2, 8, 705 },
			["Enjoybro|shekzeer"] = { 1, 2, 8, 807 },
			["Katkota|shekzeer"] = { 3, 0, 33, 827 },
			["Betix|shekzeer"] = { 0, 2, -10, 647 },
			["Crazyskiill|shekzeer"] = { 0, 2, -2, 1156 },
			["Idontflinch|garalon"] = { 2, 0, 19, 647 },
			["Nohealingyou|shekzeer"] = { 0, 2, 0, 647 },
			["Srtwhippa|everlook"] = { 2, 0, 25, 790 },
			["Tilirao|mirage-raceway"] = { 0, 2, -3, 467 },
			["Cavitas|everlook"] = { 0, 1, -10, 750 },
			["Commitment|shekzeer"] = { 0, 1, -9, 706 },
			["Orestis|norushen"] = { 0, 1, -2, 1007 },
			["Xuen|everlook"] = { 0, 1, -9, 647 },
		},
		[2] = {
			["Holylax|garalon"] = { 8, 1, 30, 1007 },
			["Гаррош|flamegor"] = { 8, 1, 36, 1007 },
			["Gnomitta|hoptallus"] = { 0, 8, 0, 990 },
			["Screwella|firemaw"] = { 0, 8, 0, 1007 },
			["Lazinka|norushen"] = { 6, 1, 23, 1007 },
			["Skorpiys|norushen"] = { 2, 0, 8, 1007 },
			["Derxibro|shekzeer"] = { 1, 0, 4, 1035 },
			["Savexx|shekzeer"] = { 1, 0, 4, 1026 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 1035 },
		},
	},
}

