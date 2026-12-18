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
	built = 1797580823,
	builtText = "2026-12-18 03:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Tilirao|mirage-raceway"] = { 0, 1, 0, 166 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 1, 0, 5, 346 },
			["Tilirao|mirage-raceway"] = { 0, 1, 0, 166 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 15, 13, -46, 520 },
			["Mythrugun|garalon"] = { 8, 6, 24, 614 },
			["Tsukuyommi|garalon"] = { 8, 6, 24, 615 },
			["Andysgone|shekzeer"] = { 6, 6, 6, 620 },
			["Kobra|shekzeer"] = { 6, 6, 6, 621 },
			["Karnex|shekzeer"] = { 7, 4, 24, 526 },
			["Brazqrx|shekzeer"] = { 6, 4, 11, 587 },
			["Doublecheese|shekzeer"] = { 6, 4, -2, 586 },
			["Blyatmanx|shekzeer"] = { 6, 3, 51, 532 },
			["Doublebust|shekzeer"] = { 6, 3, 46, 532 },
			["Cõmbustz|shekzeer"] = { 2, 6, -21, 647 },
			["Rainbowrider|shekzeer"] = { 2, 6, -22, 646 },
			["Biggestegoeu|shekzeer"] = { 4, 3, -25, 472 },
			["Rp|shekzeer"] = { 4, 3, 43, 517 },
			["ßonnießlue|shekzeer"] = { 5, 2, -8, 570 },
			["Frannkytv|shekzeer"] = { 0, 5, -55, 526 },
			["Outerspacé|shekzeer"] = { 1, 4, 21, 498 },
			["Smashbangz|shekzeer"] = { 1, 4, 22, 466 },
			["Gitrdone|shekzeer"] = { 1, 3, -10, 687 },
			["Rainbowrïder|shekzeer"] = { 1, 3, -7, 687 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -20, 605 },
			["Sumtinrother|shekzeer"] = { 0, 3, -20, 622 },
			["Kream|shekzeer"] = { 1, 0, 5, 346 },
			["Satåna|shekzeer"] = { 1, 0, 7, 712 },
			["Tilirao|mirage-raceway"] = { 0, 1, 0, 166 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 7, 712 },
			["Vercettixx|shekzeer"] = { 1, 0, 2, 693 },
			["Zïpzïpzåpzåp|shekzeer"] = { 1, 0, 13, 456 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 15, 13, -46, 520 },
			["Mythrugun|garalon"] = { 8, 6, 24, 614 },
			["Tsukuyommi|garalon"] = { 8, 6, 24, 615 },
			["Andysgone|shekzeer"] = { 6, 6, 6, 620 },
			["Kobra|shekzeer"] = { 6, 6, 6, 621 },
			["Karnex|shekzeer"] = { 7, 4, 24, 526 },
			["Brazqrx|shekzeer"] = { 6, 4, 11, 587 },
			["Doublecheese|shekzeer"] = { 6, 4, -2, 586 },
			["Blyatmanx|shekzeer"] = { 6, 3, 51, 532 },
			["Doublebust|shekzeer"] = { 6, 3, 46, 532 },
			["Cõmbustz|shekzeer"] = { 2, 6, -21, 647 },
			["Rainbowrider|shekzeer"] = { 2, 6, -22, 646 },
			["Biggestegoeu|shekzeer"] = { 4, 3, -25, 472 },
			["Rp|shekzeer"] = { 4, 3, 43, 517 },
			["ßonnießlue|shekzeer"] = { 5, 2, -8, 570 },
			["Frannkytv|shekzeer"] = { 0, 5, -55, 526 },
			["Outerspacé|shekzeer"] = { 1, 4, 21, 498 },
			["Smashbangz|shekzeer"] = { 1, 4, 22, 466 },
			["Gitrdone|shekzeer"] = { 1, 3, -10, 687 },
			["Rainbowrïder|shekzeer"] = { 1, 3, -7, 687 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -20, 605 },
			["Sumtinrother|shekzeer"] = { 0, 3, -20, 622 },
			["Kream|shekzeer"] = { 1, 0, 5, 346 },
			["Satåna|shekzeer"] = { 1, 0, 7, 712 },
			["Tilirao|mirage-raceway"] = { 0, 1, 0, 166 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 7, 712 },
			["Vercettixx|shekzeer"] = { 1, 0, 2, 693 },
			["Zïpzïpzåpzåp|shekzeer"] = { 1, 0, 13, 456 },
		},
	},
}

