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
	built = 1796198434,
	builtText = "2026-12-02 03:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Grumpyolbaby|shekzeer"] = { 4, 1, 19, 348 },
			["Hopedieslast|shekzeer"] = { 4, 1, 30, 348 },
			["Ithildrin|mirage-raceway"] = { 2, 3, -2, 348 },
			["Tilirao|mirage-raceway"] = { 0, 2, -3, 348 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ithildrin|mirage-raceway"] = { 13, 20, -24, 348 },
			["Grumpyolbaby|shekzeer"] = { 18, 14, 44, 348 },
			["Savexx|shekzeer"] = { 13, 18, -25, 417 },
			["Hanteryaga|shekzeer"] = { 7, 11, 33, 708 },
			["Hopedieslast|shekzeer"] = { 10, 8, 42, 348 },
			["ßonnießlue|shekzeer"] = { 13, 5, 12, 528 },
			["Yhwatch|shekzeer"] = { 13, 5, 19, 528 },
			["Doublecheese|shekzeer"] = { 6, 11, -84, 543 },
			["Abdiwallahi|shekzeer"] = { 8, 6, 129, 528 },
			["Brazqr|shekzeer"] = { 10, 4, 33, 688 },
			["Frannkytv|shekzeer"] = { 7, 6, 28, 598 },
			["Taillung|shekzeer"] = { 11, 2, 30, 697 },
			["ßlinkd|shekzeer"] = { 8, 4, 33, 688 },
			["Bakomba|shekzeer"] = { 5, 5, 24, 598 },
			["Flárín|shekzeer"] = { 5, 5, 43, 594 },
			["Xpa|everlook"] = { 1, 9, -85, 636 },
			["Madapasaax|shekzeer"] = { 6, 2, 27, 528 },
			["Rainbôwrider|shekzeer"] = { 3, 5, -9, 620 },
			["Sumtinrother|shekzeer"] = { 3, 5, -9, 620 },
			["Batix|shekzeer"] = { 1, 6, -19, 576 },
			["Brazqrx|shekzeer"] = { 4, 3, 10, 627 },
			["Ivonsa|garalon"] = { 4, 3, 31, 629 },
			["Satåna|garalon"] = { 7, 0, 47, 586 },
			["Vrctx|shekzeer"] = { 7, 0, 47, 586 },
			["Dopeboyxd|shekzeer"] = { 2, 3, 44, 528 },
			["Kakalocko|shekzeer"] = { 2, 3, 7, 708 },
			["Kream|shekzeer"] = { 4, 1, 55, 400 },
			["Madaurpapa|shekzeer"] = { 5, 0, 21, 708 },
			["Nightstream|hoptallus"] = { 2, 3, 9, 708 },
			["Pizzapizza|shekzeer"] = { 2, 3, -9, 712 },
			["Prayzthebozz|everlook"] = { 1, 4, 19, 670 },
			["Yezze|garalon"] = { 1, 4, -32, 671 },
			["Gitrdone|shekzeer"] = { 2, 2, 8, 585 },
			["Rainbowrïder|shekzeer"] = { 2, 2, 8, 585 },
			["Enjoybro|shekzeer"] = { 1, 2, 8, 687 },
			["Katkota|shekzeer"] = { 3, 0, 33, 708 },
			["Betix|shekzeer"] = { 0, 2, -10, 528 },
			["Idontflinch|garalon"] = { 2, 0, 19, 528 },
			["Nohealingyou|shekzeer"] = { 0, 2, 0, 528 },
			["Srtwhippa|everlook"] = { 2, 0, 25, 670 },
			["Tilirao|mirage-raceway"] = { 0, 2, -3, 348 },
			["Cavitas|everlook"] = { 0, 1, -10, 630 },
			["Commitment|shekzeer"] = { 0, 1, -9, 586 },
			["Xuen|everlook"] = { 0, 1, -9, 528 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ithildrin|mirage-raceway"] = { 17, 21, 33, 348 },
			["Grumpyolbaby|shekzeer"] = { 18, 14, 44, 348 },
			["Savexx|shekzeer"] = { 13, 18, -25, 417 },
			["Aquohard|shekzeer"] = { 8, 16, 39, 748 },
			["Hanteryaga|shekzeer"] = { 8, 16, 39, 708 },
			["Hopedieslast|shekzeer"] = { 10, 8, 42, 348 },
			["ßonnießlue|shekzeer"] = { 13, 5, 12, 528 },
			["Yhwatch|shekzeer"] = { 13, 5, 19, 528 },
			["Doublecheese|shekzeer"] = { 6, 11, -84, 543 },
			["Abdiwallahi|shekzeer"] = { 8, 6, 129, 528 },
			["Brazqr|shekzeer"] = { 10, 4, 33, 688 },
			["Frannkytv|shekzeer"] = { 7, 6, 28, 598 },
			["Taillung|shekzeer"] = { 11, 2, 30, 697 },
			["Bakomba|shekzeer"] = { 7, 5, 28, 598 },
			["Flárín|shekzeer"] = { 7, 5, 47, 594 },
			["ßlinkd|shekzeer"] = { 8, 4, 33, 688 },
			["Tastemydmg|shekzeer"] = { 6, 6, 17, 776 },
			["Tyralíon|shekzeer"] = { 6, 6, 17, 776 },
			["Xpa|everlook"] = { 1, 9, -85, 636 },
			["Madapasaax|shekzeer"] = { 6, 2, 27, 528 },
			["Madaurmada|shekzeer"] = { 5, 3, -50, 888 },
			["Rainbôwrider|shekzeer"] = { 3, 5, -9, 620 },
			["Sumtinrother|shekzeer"] = { 3, 5, -9, 620 },
			["Batix|shekzeer"] = { 1, 6, -19, 576 },
			["Brazqrx|shekzeer"] = { 4, 3, 10, 627 },
			["Ivonsa|garalon"] = { 4, 3, 31, 629 },
			["Kream|shekzeer"] = { 4, 3, 53, 400 },
			["Makkezi|shekzeer"] = { 1, 6, -13, 803 },
			["Satåna|garalon"] = { 7, 0, 47, 586 },
			["Vrctx|shekzeer"] = { 7, 0, 47, 586 },
			["Ziggemaster|shekzeer"] = { 1, 6, -11, 803 },
			["Dopeboyxd|shekzeer"] = { 2, 3, 44, 528 },
			["Kakalocko|shekzeer"] = { 2, 3, 7, 708 },
			["Madaurpapa|shekzeer"] = { 5, 0, 21, 708 },
			["Nightstream|hoptallus"] = { 2, 3, 9, 708 },
			["Pizzapizza|shekzeer"] = { 2, 3, -9, 712 },
			["Prayzthebozz|everlook"] = { 1, 4, 19, 670 },
			["Yezze|garalon"] = { 1, 4, -32, 671 },
			["Btix|shekzeer"] = { 1, 3, 21, 725 },
			["Gitrdone|shekzeer"] = { 2, 2, 8, 585 },
			["Heallnah|shekzeer"] = { 0, 4, -33, 766 },
			["Rainbowrïder|shekzeer"] = { 2, 2, 8, 585 },
			["Enjoybro|shekzeer"] = { 1, 2, 8, 687 },
			["Katkota|shekzeer"] = { 3, 0, 33, 708 },
			["Betix|shekzeer"] = { 0, 2, -10, 528 },
			["Crazyskiill|shekzeer"] = { 0, 2, -2, 1036 },
			["Idontflinch|garalon"] = { 2, 0, 19, 528 },
			["Nohealingyou|shekzeer"] = { 0, 2, 0, 528 },
			["Srtwhippa|everlook"] = { 2, 0, 25, 670 },
			["Tilirao|mirage-raceway"] = { 0, 2, -3, 348 },
			["Cavitas|everlook"] = { 0, 1, -10, 630 },
			["Commitment|shekzeer"] = { 0, 1, -9, 586 },
			["Orestis|norushen"] = { 0, 1, -2, 887 },
			["Xuen|everlook"] = { 0, 1, -9, 528 },
		},
		[2] = {
			["Holylax|garalon"] = { 8, 1, 30, 888 },
			["Гаррош|flamegor"] = { 8, 1, 36, 888 },
			["Gnomitta|hoptallus"] = { 0, 8, 0, 870 },
			["Screwella|firemaw"] = { 0, 8, 0, 888 },
			["Lazinka|norushen"] = { 6, 1, 23, 888 },
			["Skorpiys|norushen"] = { 2, 0, 8, 888 },
			["Derxibro|shekzeer"] = { 1, 0, 4, 915 },
			["Savexx|shekzeer"] = { 1, 0, 4, 906 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 915 },
		},
	},
}

