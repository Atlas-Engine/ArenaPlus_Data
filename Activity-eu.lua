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
	built = 1797602425,
	builtText = "2026-12-18 09:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 1, 0, 5, 706 },
			["Tilirao|mirage-raceway"] = { 0, 1, 0, 526 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 15, 13, -46, 880 },
			["Mythrugun|garalon"] = { 8, 6, 24, 974 },
			["Tsukuyommi|garalon"] = { 8, 6, 24, 975 },
			["Andysgone|shekzeer"] = { 6, 6, 6, 980 },
			["Kobra|shekzeer"] = { 6, 6, 6, 981 },
			["Karnex|shekzeer"] = { 7, 4, 24, 886 },
			["Brazqrx|shekzeer"] = { 6, 4, 11, 947 },
			["Doublecheese|shekzeer"] = { 6, 4, -2, 946 },
			["Blyatmanx|shekzeer"] = { 6, 3, 51, 892 },
			["Doublebust|shekzeer"] = { 6, 3, 46, 892 },
			["Cõmbustz|shekzeer"] = { 2, 6, -21, 1007 },
			["Rainbowrider|shekzeer"] = { 2, 6, -22, 1006 },
			["Biggestegoeu|shekzeer"] = { 4, 3, -25, 832 },
			["Rp|shekzeer"] = { 4, 3, 43, 878 },
			["ßonnießlue|shekzeer"] = { 5, 2, -8, 930 },
			["Frannkytv|shekzeer"] = { 0, 5, -55, 886 },
			["Outerspacé|shekzeer"] = { 1, 4, 21, 858 },
			["Smashbangz|shekzeer"] = { 1, 4, 22, 826 },
			["Gitrdone|shekzeer"] = { 1, 3, -10, 1048 },
			["Rainbowrïder|shekzeer"] = { 1, 3, -7, 1047 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -20, 965 },
			["Sumtinrother|shekzeer"] = { 0, 3, -20, 982 },
			["Kream|shekzeer"] = { 1, 0, 5, 706 },
			["Satåna|shekzeer"] = { 1, 0, 7, 1072 },
			["Tilirao|mirage-raceway"] = { 0, 1, 0, 526 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 7, 1072 },
			["Vercettixx|shekzeer"] = { 1, 0, 2, 1053 },
			["Zïpzïpzåpzåp|shekzeer"] = { 1, 0, 13, 816 },
		},
	},
}

