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
	built = 1797591623,
	builtText = "2026-12-18 06:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Tilirao|mirage-raceway"] = { 0, 1, 0, 346 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 15, 13, -46, 700 },
			["Karnex|shekzeer"] = { 7, 4, 24, 706 },
			["Blyatmanx|shekzeer"] = { 6, 3, 51, 712 },
			["Doublebust|shekzeer"] = { 6, 3, 46, 712 },
			["Rp|shekzeer"] = { 4, 3, 43, 697 },
			["Biggestegoeu|shekzeer"] = { 4, 2, -15, 652 },
			["Smashbangz|shekzeer"] = { 1, 4, 22, 646 },
			["Outerspacé|shekzeer"] = { 1, 3, 21, 678 },
			["Frannkytv|shekzeer"] = { 0, 2, -17, 706 },
			["Kream|shekzeer"] = { 1, 0, 5, 526 },
			["Tilirao|mirage-raceway"] = { 0, 1, 0, 346 },
			["Zïpzïpzåpzåp|shekzeer"] = { 1, 0, 13, 636 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 15, 13, -46, 700 },
			["Mythrugun|garalon"] = { 8, 6, 24, 794 },
			["Tsukuyommi|garalon"] = { 8, 6, 24, 795 },
			["Andysgone|shekzeer"] = { 6, 6, 6, 800 },
			["Kobra|shekzeer"] = { 6, 6, 6, 801 },
			["Karnex|shekzeer"] = { 7, 4, 24, 706 },
			["Brazqrx|shekzeer"] = { 6, 4, 11, 767 },
			["Doublecheese|shekzeer"] = { 6, 4, -2, 766 },
			["Blyatmanx|shekzeer"] = { 6, 3, 51, 712 },
			["Doublebust|shekzeer"] = { 6, 3, 46, 712 },
			["Cõmbustz|shekzeer"] = { 2, 6, -21, 827 },
			["Rainbowrider|shekzeer"] = { 2, 6, -22, 826 },
			["Biggestegoeu|shekzeer"] = { 4, 3, -25, 652 },
			["Rp|shekzeer"] = { 4, 3, 43, 697 },
			["ßonnießlue|shekzeer"] = { 5, 2, -8, 750 },
			["Frannkytv|shekzeer"] = { 0, 5, -55, 706 },
			["Outerspacé|shekzeer"] = { 1, 4, 21, 678 },
			["Smashbangz|shekzeer"] = { 1, 4, 22, 646 },
			["Gitrdone|shekzeer"] = { 1, 3, -10, 867 },
			["Rainbowrïder|shekzeer"] = { 1, 3, -7, 867 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -20, 785 },
			["Sumtinrother|shekzeer"] = { 0, 3, -20, 802 },
			["Kream|shekzeer"] = { 1, 0, 5, 526 },
			["Satåna|shekzeer"] = { 1, 0, 7, 892 },
			["Tilirao|mirage-raceway"] = { 0, 1, 0, 346 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 7, 892 },
			["Vercettixx|shekzeer"] = { 1, 0, 2, 873 },
			["Zïpzïpzåpzåp|shekzeer"] = { 1, 0, 13, 636 },
		},
	},
}

