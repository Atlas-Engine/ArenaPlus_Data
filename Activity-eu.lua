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
	built = 1796209223,
	builtText = "2026-12-02 06:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Grumpyolbaby|shekzeer"] = { 14, 11, 44, 527 },
			["Ithildrin|mirage-raceway"] = { 4, 12, -41, 527 },
			["Abdiwallahi|shekzeer"] = { 8, 6, 129, 707 },
			["Savexx|shekzeer"] = { 4, 8, -36, 596 },
			["Hopedieslast|shekzeer"] = { 6, 5, 30, 527 },
			["ßonnießlue|shekzeer"] = { 6, 0, 18, 707 },
			["Yhwatch|shekzeer"] = { 6, 0, 21, 707 },
			["Betix|shekzeer"] = { 0, 2, -10, 707 },
			["Dopeboyxd|shekzeer"] = { 0, 2, 0, 707 },
			["Idontflinch|garalon"] = { 2, 0, 19, 707 },
			["Kream|shekzeer"] = { 1, 1, 7, 580 },
			["Nohealingyou|shekzeer"] = { 0, 2, 0, 707 },
			["Tilirao|mirage-raceway"] = { 0, 2, -3, 527 },
			["Madapasaax|shekzeer"] = { 1, 0, 5, 707 },
			["Xuen|everlook"] = { 0, 1, -9, 707 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ithildrin|mirage-raceway"] = { 17, 21, 33, 527 },
			["Grumpyolbaby|shekzeer"] = { 18, 14, 44, 527 },
			["Savexx|shekzeer"] = { 13, 18, -25, 596 },
			["Aquohard|shekzeer"] = { 8, 16, 39, 928 },
			["Hanteryaga|shekzeer"] = { 8, 16, 39, 887 },
			["Hopedieslast|shekzeer"] = { 10, 8, 42, 527 },
			["ßonnießlue|shekzeer"] = { 13, 5, 12, 707 },
			["Yhwatch|shekzeer"] = { 13, 5, 19, 707 },
			["Doublecheese|shekzeer"] = { 6, 11, -84, 722 },
			["Abdiwallahi|shekzeer"] = { 8, 6, 129, 707 },
			["Brazqr|shekzeer"] = { 10, 4, 33, 868 },
			["Frannkytv|shekzeer"] = { 7, 6, 28, 777 },
			["Taillung|shekzeer"] = { 11, 2, 30, 877 },
			["Bakomba|shekzeer"] = { 7, 5, 28, 778 },
			["Flárín|shekzeer"] = { 7, 5, 47, 773 },
			["ßlinkd|shekzeer"] = { 8, 4, 33, 868 },
			["Tastemydmg|shekzeer"] = { 6, 6, 17, 956 },
			["Tyralíon|shekzeer"] = { 6, 6, 17, 956 },
			["Xpa|everlook"] = { 1, 9, -85, 816 },
			["Madapasaax|shekzeer"] = { 6, 2, 27, 707 },
			["Madaurmada|shekzeer"] = { 5, 3, -50, 1067 },
			["Rainbôwrider|shekzeer"] = { 3, 5, -9, 800 },
			["Sumtinrother|shekzeer"] = { 3, 5, -9, 800 },
			["Batix|shekzeer"] = { 1, 6, -19, 756 },
			["Brazqrx|shekzeer"] = { 4, 3, 10, 807 },
			["Ivonsa|garalon"] = { 4, 3, 31, 808 },
			["Kream|shekzeer"] = { 4, 3, 53, 580 },
			["Makkezi|shekzeer"] = { 1, 6, -13, 983 },
			["Satåna|garalon"] = { 7, 0, 47, 766 },
			["Vrctx|shekzeer"] = { 7, 0, 47, 766 },
			["Ziggemaster|shekzeer"] = { 1, 6, -11, 983 },
			["Dopeboyxd|shekzeer"] = { 2, 3, 44, 707 },
			["Kakalocko|shekzeer"] = { 2, 3, 7, 887 },
			["Madaurpapa|shekzeer"] = { 5, 0, 21, 887 },
			["Nightstream|hoptallus"] = { 2, 3, 9, 887 },
			["Pizzapizza|shekzeer"] = { 2, 3, -9, 892 },
			["Prayzthebozz|everlook"] = { 1, 4, 19, 850 },
			["Yezze|garalon"] = { 1, 4, -32, 851 },
			["Btix|shekzeer"] = { 1, 3, 21, 905 },
			["Gitrdone|shekzeer"] = { 2, 2, 8, 765 },
			["Heallnah|shekzeer"] = { 0, 4, -33, 946 },
			["Rainbowrïder|shekzeer"] = { 2, 2, 8, 765 },
			["Enjoybro|shekzeer"] = { 1, 2, 8, 867 },
			["Katkota|shekzeer"] = { 3, 0, 33, 887 },
			["Betix|shekzeer"] = { 0, 2, -10, 707 },
			["Crazyskiill|shekzeer"] = { 0, 2, -2, 1216 },
			["Idontflinch|garalon"] = { 2, 0, 19, 707 },
			["Nohealingyou|shekzeer"] = { 0, 2, 0, 707 },
			["Srtwhippa|everlook"] = { 2, 0, 25, 850 },
			["Tilirao|mirage-raceway"] = { 0, 2, -3, 527 },
			["Cavitas|everlook"] = { 0, 1, -10, 810 },
			["Commitment|shekzeer"] = { 0, 1, -9, 766 },
			["Orestis|norushen"] = { 0, 1, -2, 1067 },
			["Xuen|everlook"] = { 0, 1, -9, 707 },
		},
		[2] = {
			["Holylax|garalon"] = { 8, 1, 30, 1067 },
			["Гаррош|flamegor"] = { 8, 1, 36, 1067 },
			["Gnomitta|hoptallus"] = { 0, 8, 0, 1050 },
			["Screwella|firemaw"] = { 0, 8, 0, 1067 },
			["Lazinka|norushen"] = { 6, 1, 23, 1067 },
			["Skorpiys|norushen"] = { 2, 0, 8, 1067 },
			["Derxibro|shekzeer"] = { 1, 0, 4, 1095 },
			["Savexx|shekzeer"] = { 1, 0, 4, 1086 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 1095 },
		},
	},
}

