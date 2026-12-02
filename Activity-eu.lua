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
	built = 1796191234,
	builtText = "2026-12-02 01:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 3, 4, -24, 297 },
			["Grumpyolbaby|shekzeer"] = { 4, 1, 19, 228 },
			["Hopedieslast|shekzeer"] = { 4, 1, 30, 228 },
			["Ithildrin|mirage-raceway"] = { 2, 3, -2, 228 },
			["Kream|shekzeer"] = { 1, 1, 7, 280 },
			["Tilirao|mirage-raceway"] = { 0, 2, -3, 228 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ithildrin|mirage-raceway"] = { 13, 20, -24, 228 },
			["Grumpyolbaby|shekzeer"] = { 18, 14, 44, 228 },
			["Savexx|shekzeer"] = { 13, 18, -25, 297 },
			["Aquohard|shekzeer"] = { 7, 11, 33, 628 },
			["Hanteryaga|shekzeer"] = { 7, 11, 33, 588 },
			["Hopedieslast|shekzeer"] = { 10, 8, 42, 228 },
			["ßonnießlue|shekzeer"] = { 13, 5, 12, 408 },
			["Yhwatch|shekzeer"] = { 13, 5, 19, 408 },
			["Doublecheese|shekzeer"] = { 6, 11, -84, 423 },
			["Abdiwallahi|shekzeer"] = { 8, 6, 129, 408 },
			["Brazqr|shekzeer"] = { 10, 4, 33, 568 },
			["Frannkytv|shekzeer"] = { 7, 6, 28, 478 },
			["Taillung|shekzeer"] = { 11, 2, 30, 577 },
			["ßlinkd|shekzeer"] = { 8, 4, 33, 568 },
			["Tastemydmg|shekzeer"] = { 6, 6, 17, 656 },
			["Tyralíon|shekzeer"] = { 6, 6, 17, 656 },
			["Bakomba|shekzeer"] = { 5, 5, 24, 478 },
			["Flárín|shekzeer"] = { 5, 5, 43, 474 },
			["Xpa|everlook"] = { 1, 9, -85, 516 },
			["Madapasaax|shekzeer"] = { 6, 2, 27, 408 },
			["Rainbôwrider|shekzeer"] = { 3, 5, -9, 500 },
			["Sumtinrother|shekzeer"] = { 3, 5, -9, 500 },
			["Batix|shekzeer"] = { 1, 6, -19, 456 },
			["Brazqrx|shekzeer"] = { 4, 3, 10, 507 },
			["Ivonsa|garalon"] = { 4, 3, 31, 509 },
			["Makkezi|shekzeer"] = { 1, 6, -13, 683 },
			["Satåna|garalon"] = { 7, 0, 47, 466 },
			["Vrctx|shekzeer"] = { 7, 0, 47, 466 },
			["Ziggemaster|shekzeer"] = { 1, 6, -11, 683 },
			["Dopeboyxd|shekzeer"] = { 2, 3, 44, 408 },
			["Kakalocko|shekzeer"] = { 2, 3, 7, 588 },
			["Kream|shekzeer"] = { 4, 1, 55, 280 },
			["Madaurpapa|shekzeer"] = { 5, 0, 21, 588 },
			["Nightstream|hoptallus"] = { 2, 3, 9, 588 },
			["Pizzapizza|shekzeer"] = { 2, 3, -9, 592 },
			["Prayzthebozz|everlook"] = { 1, 4, 19, 550 },
			["Yezze|garalon"] = { 1, 4, -32, 551 },
			["Btix|shekzeer"] = { 1, 3, 21, 605 },
			["Gitrdone|shekzeer"] = { 2, 2, 8, 465 },
			["Heallnah|shekzeer"] = { 0, 4, -33, 646 },
			["Rainbowrïder|shekzeer"] = { 2, 2, 8, 465 },
			["Enjoybro|shekzeer"] = { 1, 2, 8, 567 },
			["Katkota|shekzeer"] = { 3, 0, 33, 588 },
			["Betix|shekzeer"] = { 0, 2, -10, 408 },
			["Idontflinch|garalon"] = { 2, 0, 19, 408 },
			["Nohealingyou|shekzeer"] = { 0, 2, 0, 408 },
			["Srtwhippa|everlook"] = { 2, 0, 25, 550 },
			["Tilirao|mirage-raceway"] = { 0, 2, -3, 228 },
			["Cavitas|everlook"] = { 0, 1, -10, 510 },
			["Commitment|shekzeer"] = { 0, 1, -9, 466 },
			["Xuen|everlook"] = { 0, 1, -9, 408 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ithildrin|mirage-raceway"] = { 17, 21, 33, 228 },
			["Grumpyolbaby|shekzeer"] = { 18, 14, 44, 228 },
			["Savexx|shekzeer"] = { 13, 18, -25, 297 },
			["Aquohard|shekzeer"] = { 8, 16, 39, 628 },
			["Hanteryaga|shekzeer"] = { 8, 16, 39, 588 },
			["Hopedieslast|shekzeer"] = { 10, 8, 42, 228 },
			["ßonnießlue|shekzeer"] = { 13, 5, 12, 408 },
			["Yhwatch|shekzeer"] = { 13, 5, 19, 408 },
			["Doublecheese|shekzeer"] = { 6, 11, -84, 423 },
			["Abdiwallahi|shekzeer"] = { 8, 6, 129, 408 },
			["Brazqr|shekzeer"] = { 10, 4, 33, 568 },
			["Frannkytv|shekzeer"] = { 7, 6, 28, 478 },
			["Taillung|shekzeer"] = { 11, 2, 30, 577 },
			["Bakomba|shekzeer"] = { 7, 5, 28, 478 },
			["Flárín|shekzeer"] = { 7, 5, 47, 474 },
			["ßlinkd|shekzeer"] = { 8, 4, 33, 568 },
			["Tastemydmg|shekzeer"] = { 6, 6, 17, 656 },
			["Tyralíon|shekzeer"] = { 6, 6, 17, 656 },
			["Xpa|everlook"] = { 1, 9, -85, 516 },
			["Madapasaax|shekzeer"] = { 6, 2, 27, 408 },
			["Madaurmada|shekzeer"] = { 5, 3, -50, 768 },
			["Rainbôwrider|shekzeer"] = { 3, 5, -9, 500 },
			["Sumtinrother|shekzeer"] = { 3, 5, -9, 500 },
			["Batix|shekzeer"] = { 1, 6, -19, 456 },
			["Brazqrx|shekzeer"] = { 4, 3, 10, 507 },
			["Ivonsa|garalon"] = { 4, 3, 31, 509 },
			["Kream|shekzeer"] = { 4, 3, 53, 280 },
			["Makkezi|shekzeer"] = { 1, 6, -13, 683 },
			["Satåna|garalon"] = { 7, 0, 47, 466 },
			["Vrctx|shekzeer"] = { 7, 0, 47, 466 },
			["Ziggemaster|shekzeer"] = { 1, 6, -11, 683 },
			["Dopeboyxd|shekzeer"] = { 2, 3, 44, 408 },
			["Kakalocko|shekzeer"] = { 2, 3, 7, 588 },
			["Madaurpapa|shekzeer"] = { 5, 0, 21, 588 },
			["Nightstream|hoptallus"] = { 2, 3, 9, 588 },
			["Pizzapizza|shekzeer"] = { 2, 3, -9, 592 },
			["Prayzthebozz|everlook"] = { 1, 4, 19, 550 },
			["Yezze|garalon"] = { 1, 4, -32, 551 },
			["Btix|shekzeer"] = { 1, 3, 21, 605 },
			["Gitrdone|shekzeer"] = { 2, 2, 8, 465 },
			["Heallnah|shekzeer"] = { 0, 4, -33, 646 },
			["Rainbowrïder|shekzeer"] = { 2, 2, 8, 465 },
			["Enjoybro|shekzeer"] = { 1, 2, 8, 567 },
			["Katkota|shekzeer"] = { 3, 0, 33, 588 },
			["Betix|shekzeer"] = { 0, 2, -10, 408 },
			["Crazyskiill|shekzeer"] = { 0, 2, -2, 916 },
			["Idontflinch|garalon"] = { 2, 0, 19, 408 },
			["Nohealingyou|shekzeer"] = { 0, 2, 0, 408 },
			["Srtwhippa|everlook"] = { 2, 0, 25, 550 },
			["Tilirao|mirage-raceway"] = { 0, 2, -3, 228 },
			["Cavitas|everlook"] = { 0, 1, -10, 510 },
			["Commitment|shekzeer"] = { 0, 1, -9, 466 },
			["Orestis|norushen"] = { 0, 1, -2, 767 },
			["Xuen|everlook"] = { 0, 1, -9, 408 },
		},
		[2] = {
			["Holylax|garalon"] = { 8, 1, 30, 768 },
			["Гаррош|flamegor"] = { 8, 1, 36, 768 },
			["Gnomitta|hoptallus"] = { 0, 8, 0, 750 },
			["Screwella|firemaw"] = { 0, 8, 0, 768 },
			["Lazinka|norushen"] = { 6, 1, 23, 768 },
			["Skorpiys|norushen"] = { 2, 0, 8, 768 },
			["Derxibro|shekzeer"] = { 1, 0, 4, 795 },
			["Savexx|shekzeer"] = { 1, 0, 4, 786 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 795 },
		},
	},
}

