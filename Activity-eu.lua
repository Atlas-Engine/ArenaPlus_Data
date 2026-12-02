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
	built = 1796194834,
	builtText = "2026-12-02 02:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 3, 4, -24, 357 },
			["Grumpyolbaby|shekzeer"] = { 4, 1, 19, 288 },
			["Hopedieslast|shekzeer"] = { 4, 1, 30, 288 },
			["Ithildrin|mirage-raceway"] = { 2, 3, -2, 288 },
			["Kream|shekzeer"] = { 1, 1, 7, 340 },
			["Tilirao|mirage-raceway"] = { 0, 2, -3, 288 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ithildrin|mirage-raceway"] = { 13, 20, -24, 288 },
			["Grumpyolbaby|shekzeer"] = { 18, 14, 44, 288 },
			["Savexx|shekzeer"] = { 13, 18, -25, 357 },
			["Aquohard|shekzeer"] = { 7, 11, 33, 688 },
			["Hanteryaga|shekzeer"] = { 7, 11, 33, 648 },
			["Hopedieslast|shekzeer"] = { 10, 8, 42, 288 },
			["ßonnießlue|shekzeer"] = { 13, 5, 12, 468 },
			["Yhwatch|shekzeer"] = { 13, 5, 19, 468 },
			["Doublecheese|shekzeer"] = { 6, 11, -84, 483 },
			["Abdiwallahi|shekzeer"] = { 8, 6, 129, 468 },
			["Brazqr|shekzeer"] = { 10, 4, 33, 628 },
			["Frannkytv|shekzeer"] = { 7, 6, 28, 538 },
			["Taillung|shekzeer"] = { 11, 2, 30, 637 },
			["ßlinkd|shekzeer"] = { 8, 4, 33, 628 },
			["Tastemydmg|shekzeer"] = { 6, 6, 17, 716 },
			["Tyralíon|shekzeer"] = { 6, 6, 17, 716 },
			["Bakomba|shekzeer"] = { 5, 5, 24, 538 },
			["Flárín|shekzeer"] = { 5, 5, 43, 534 },
			["Xpa|everlook"] = { 1, 9, -85, 576 },
			["Madapasaax|shekzeer"] = { 6, 2, 27, 468 },
			["Rainbôwrider|shekzeer"] = { 3, 5, -9, 560 },
			["Sumtinrother|shekzeer"] = { 3, 5, -9, 560 },
			["Batix|shekzeer"] = { 1, 6, -19, 516 },
			["Brazqrx|shekzeer"] = { 4, 3, 10, 567 },
			["Ivonsa|garalon"] = { 4, 3, 31, 569 },
			["Satåna|garalon"] = { 7, 0, 47, 526 },
			["Vrctx|shekzeer"] = { 7, 0, 47, 526 },
			["Dopeboyxd|shekzeer"] = { 2, 3, 44, 468 },
			["Kakalocko|shekzeer"] = { 2, 3, 7, 648 },
			["Kream|shekzeer"] = { 4, 1, 55, 340 },
			["Madaurpapa|shekzeer"] = { 5, 0, 21, 648 },
			["Nightstream|hoptallus"] = { 2, 3, 9, 648 },
			["Pizzapizza|shekzeer"] = { 2, 3, -9, 652 },
			["Prayzthebozz|everlook"] = { 1, 4, 19, 610 },
			["Yezze|garalon"] = { 1, 4, -32, 611 },
			["Btix|shekzeer"] = { 1, 3, 21, 665 },
			["Gitrdone|shekzeer"] = { 2, 2, 8, 525 },
			["Heallnah|shekzeer"] = { 0, 4, -33, 706 },
			["Rainbowrïder|shekzeer"] = { 2, 2, 8, 525 },
			["Enjoybro|shekzeer"] = { 1, 2, 8, 627 },
			["Katkota|shekzeer"] = { 3, 0, 33, 648 },
			["Betix|shekzeer"] = { 0, 2, -10, 468 },
			["Idontflinch|garalon"] = { 2, 0, 19, 468 },
			["Nohealingyou|shekzeer"] = { 0, 2, 0, 468 },
			["Srtwhippa|everlook"] = { 2, 0, 25, 610 },
			["Tilirao|mirage-raceway"] = { 0, 2, -3, 288 },
			["Cavitas|everlook"] = { 0, 1, -10, 570 },
			["Commitment|shekzeer"] = { 0, 1, -9, 526 },
			["Xuen|everlook"] = { 0, 1, -9, 468 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ithildrin|mirage-raceway"] = { 17, 21, 33, 288 },
			["Grumpyolbaby|shekzeer"] = { 18, 14, 44, 288 },
			["Savexx|shekzeer"] = { 13, 18, -25, 357 },
			["Aquohard|shekzeer"] = { 8, 16, 39, 688 },
			["Hanteryaga|shekzeer"] = { 8, 16, 39, 648 },
			["Hopedieslast|shekzeer"] = { 10, 8, 42, 288 },
			["ßonnießlue|shekzeer"] = { 13, 5, 12, 468 },
			["Yhwatch|shekzeer"] = { 13, 5, 19, 468 },
			["Doublecheese|shekzeer"] = { 6, 11, -84, 483 },
			["Abdiwallahi|shekzeer"] = { 8, 6, 129, 468 },
			["Brazqr|shekzeer"] = { 10, 4, 33, 628 },
			["Frannkytv|shekzeer"] = { 7, 6, 28, 538 },
			["Taillung|shekzeer"] = { 11, 2, 30, 637 },
			["Bakomba|shekzeer"] = { 7, 5, 28, 538 },
			["Flárín|shekzeer"] = { 7, 5, 47, 534 },
			["ßlinkd|shekzeer"] = { 8, 4, 33, 628 },
			["Tastemydmg|shekzeer"] = { 6, 6, 17, 716 },
			["Tyralíon|shekzeer"] = { 6, 6, 17, 716 },
			["Xpa|everlook"] = { 1, 9, -85, 576 },
			["Madapasaax|shekzeer"] = { 6, 2, 27, 468 },
			["Madaurmada|shekzeer"] = { 5, 3, -50, 828 },
			["Rainbôwrider|shekzeer"] = { 3, 5, -9, 560 },
			["Sumtinrother|shekzeer"] = { 3, 5, -9, 560 },
			["Batix|shekzeer"] = { 1, 6, -19, 516 },
			["Brazqrx|shekzeer"] = { 4, 3, 10, 567 },
			["Ivonsa|garalon"] = { 4, 3, 31, 569 },
			["Kream|shekzeer"] = { 4, 3, 53, 340 },
			["Makkezi|shekzeer"] = { 1, 6, -13, 743 },
			["Satåna|garalon"] = { 7, 0, 47, 526 },
			["Vrctx|shekzeer"] = { 7, 0, 47, 526 },
			["Ziggemaster|shekzeer"] = { 1, 6, -11, 743 },
			["Dopeboyxd|shekzeer"] = { 2, 3, 44, 468 },
			["Kakalocko|shekzeer"] = { 2, 3, 7, 648 },
			["Madaurpapa|shekzeer"] = { 5, 0, 21, 648 },
			["Nightstream|hoptallus"] = { 2, 3, 9, 648 },
			["Pizzapizza|shekzeer"] = { 2, 3, -9, 652 },
			["Prayzthebozz|everlook"] = { 1, 4, 19, 610 },
			["Yezze|garalon"] = { 1, 4, -32, 611 },
			["Btix|shekzeer"] = { 1, 3, 21, 665 },
			["Gitrdone|shekzeer"] = { 2, 2, 8, 525 },
			["Heallnah|shekzeer"] = { 0, 4, -33, 706 },
			["Rainbowrïder|shekzeer"] = { 2, 2, 8, 525 },
			["Enjoybro|shekzeer"] = { 1, 2, 8, 627 },
			["Katkota|shekzeer"] = { 3, 0, 33, 648 },
			["Betix|shekzeer"] = { 0, 2, -10, 468 },
			["Crazyskiill|shekzeer"] = { 0, 2, -2, 976 },
			["Idontflinch|garalon"] = { 2, 0, 19, 468 },
			["Nohealingyou|shekzeer"] = { 0, 2, 0, 468 },
			["Srtwhippa|everlook"] = { 2, 0, 25, 610 },
			["Tilirao|mirage-raceway"] = { 0, 2, -3, 288 },
			["Cavitas|everlook"] = { 0, 1, -10, 570 },
			["Commitment|shekzeer"] = { 0, 1, -9, 526 },
			["Orestis|norushen"] = { 0, 1, -2, 827 },
			["Xuen|everlook"] = { 0, 1, -9, 468 },
		},
		[2] = {
			["Holylax|garalon"] = { 8, 1, 30, 828 },
			["Гаррош|flamegor"] = { 8, 1, 36, 828 },
			["Gnomitta|hoptallus"] = { 0, 8, 0, 810 },
			["Screwella|firemaw"] = { 0, 8, 0, 828 },
			["Lazinka|norushen"] = { 6, 1, 23, 828 },
			["Skorpiys|norushen"] = { 2, 0, 8, 828 },
			["Derxibro|shekzeer"] = { 1, 0, 4, 855 },
			["Savexx|shekzeer"] = { 1, 0, 4, 846 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 855 },
		},
	},
}

