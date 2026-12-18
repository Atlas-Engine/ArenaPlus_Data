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
	built = 1797552031,
	builtText = "2026-12-17 07:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 15, 13, -46, 40 },
			["Karnex|shekzeer"] = { 7, 4, 24, 47 },
			["Blyatmanx|shekzeer"] = { 6, 3, 51, 52 },
			["Doublebust|shekzeer"] = { 6, 3, 46, 52 },
			["Rp|shekzeer"] = { 4, 3, 43, 38 },
			["Outerspacé|shekzeer"] = { 1, 3, 21, 18 },
			["Biggestegoeu|shekzeer"] = { 2, 1, -7, 46 },
			["Frannkytv|shekzeer"] = { 0, 2, -17, 47 },
			["Smashbangz|shekzeer"] = { 1, 1, 22, 47 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 15, 13, -46, 40 },
			["Andysgone|shekzeer"] = { 6, 6, 6, 140 },
			["Kobra|shekzeer"] = { 6, 6, 6, 141 },
			["Karnex|shekzeer"] = { 7, 4, 24, 47 },
			["Mythrugun|garalon"] = { 6, 5, 17, 134 },
			["Tsukuyommi|garalon"] = { 6, 5, 17, 135 },
			["Brazqrx|shekzeer"] = { 6, 4, 11, 107 },
			["Doublecheese|shekzeer"] = { 6, 4, -2, 106 },
			["Blyatmanx|shekzeer"] = { 6, 3, 51, 52 },
			["Doublebust|shekzeer"] = { 6, 3, 46, 52 },
			["Rp|shekzeer"] = { 4, 3, 43, 38 },
			["ßonnießlue|shekzeer"] = { 5, 2, -8, 90 },
			["Cõmbustz|shekzeer"] = { 1, 5, -27, 167 },
			["Rainbowrider|shekzeer"] = { 1, 5, -28, 166 },
			["Frannkytv|shekzeer"] = { 0, 5, -55, 47 },
			["Outerspacé|shekzeer"] = { 1, 4, 21, 18 },
			["Biggestegoeu|shekzeer"] = { 2, 1, -7, 46 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -20, 125 },
			["Sumtinrother|shekzeer"] = { 0, 3, -20, 142 },
			["Smashbangz|shekzeer"] = { 1, 1, 22, 47 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 15, 13, -46, 40 },
			["Mythrugun|garalon"] = { 8, 6, 24, 134 },
			["Tsukuyommi|garalon"] = { 8, 6, 24, 135 },
			["Andysgone|shekzeer"] = { 6, 6, 6, 140 },
			["Kobra|shekzeer"] = { 6, 6, 6, 141 },
			["Karnex|shekzeer"] = { 7, 4, 24, 47 },
			["Brazqrx|shekzeer"] = { 6, 4, 11, 107 },
			["Doublecheese|shekzeer"] = { 6, 4, -2, 106 },
			["Blyatmanx|shekzeer"] = { 6, 3, 51, 52 },
			["Doublebust|shekzeer"] = { 6, 3, 46, 52 },
			["Cõmbustz|shekzeer"] = { 2, 6, -21, 167 },
			["Rainbowrider|shekzeer"] = { 2, 6, -22, 166 },
			["Rp|shekzeer"] = { 4, 3, 43, 38 },
			["ßonnießlue|shekzeer"] = { 5, 2, -8, 90 },
			["Frannkytv|shekzeer"] = { 0, 5, -55, 47 },
			["Outerspacé|shekzeer"] = { 1, 4, 21, 18 },
			["Biggestegoeu|shekzeer"] = { 2, 2, -17, 46 },
			["Gitrdone|shekzeer"] = { 1, 3, -10, 208 },
			["Rainbowrïder|shekzeer"] = { 1, 3, -7, 207 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -20, 125 },
			["Sumtinrother|shekzeer"] = { 0, 3, -20, 142 },
			["Smashbangz|shekzeer"] = { 1, 1, 22, 47 },
			["Satåna|shekzeer"] = { 1, 0, 7, 232 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 7, 232 },
			["Vercettixx|shekzeer"] = { 1, 0, 2, 213 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 15, 13, -46, 40 },
			["Mythrugun|garalon"] = { 8, 6, 24, 134 },
			["Tsukuyommi|garalon"] = { 8, 6, 24, 135 },
			["Andysgone|shekzeer"] = { 6, 6, 6, 140 },
			["Kobra|shekzeer"] = { 6, 6, 6, 141 },
			["Karnex|shekzeer"] = { 7, 4, 24, 47 },
			["Brazqrx|shekzeer"] = { 6, 4, 11, 107 },
			["Doublecheese|shekzeer"] = { 6, 4, -2, 106 },
			["Blyatmanx|shekzeer"] = { 6, 3, 51, 52 },
			["Doublebust|shekzeer"] = { 6, 3, 46, 52 },
			["Cõmbustz|shekzeer"] = { 2, 6, -21, 167 },
			["Rainbowrider|shekzeer"] = { 2, 6, -22, 166 },
			["Rp|shekzeer"] = { 4, 3, 43, 38 },
			["ßonnießlue|shekzeer"] = { 5, 2, -8, 90 },
			["Frannkytv|shekzeer"] = { 0, 5, -55, 47 },
			["Outerspacé|shekzeer"] = { 1, 4, 21, 18 },
			["Biggestegoeu|shekzeer"] = { 2, 2, -17, 46 },
			["Gitrdone|shekzeer"] = { 1, 3, -10, 208 },
			["Rainbowrïder|shekzeer"] = { 1, 3, -7, 207 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -20, 125 },
			["Sumtinrother|shekzeer"] = { 0, 3, -20, 142 },
			["Smashbangz|shekzeer"] = { 1, 1, 22, 47 },
			["Satåna|shekzeer"] = { 1, 0, 7, 232 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 7, 232 },
			["Vercettixx|shekzeer"] = { 1, 0, 2, 213 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 15, 13, -46, 40 },
			["Mythrugun|garalon"] = { 8, 6, 24, 134 },
			["ßonnießlue|shekzeer"] = { 10, 4, 14, 90 },
			["Tsukuyommi|garalon"] = { 8, 6, 24, 135 },
			["Andysgone|shekzeer"] = { 6, 6, 6, 140 },
			["Kobra|shekzeer"] = { 6, 6, 6, 141 },
			["Karnex|shekzeer"] = { 7, 4, 24, 47 },
			["Twarlx|shekzeer"] = { 7, 4, 13, 1376 },
			["Brazqrx|shekzeer"] = { 6, 4, 11, 107 },
			["Doublecheese|shekzeer"] = { 6, 4, -2, 106 },
			["Blyatmanx|shekzeer"] = { 6, 3, 51, 52 },
			["Doublebust|shekzeer"] = { 6, 3, 46, 52 },
			["Cõmbustz|shekzeer"] = { 2, 6, -21, 167 },
			["Rainbowrider|shekzeer"] = { 2, 6, -22, 166 },
			["Rp|shekzeer"] = { 4, 3, 43, 38 },
			["Taillung|shekzeer"] = { 5, 2, 15, 1391 },
			["Aereus|shekzeer"] = { 5, 1, 12, 1377 },
			["Angrycubanx|shekzeer"] = { 1, 4, -36, 1414 },
			["Bláckwarrior|shekzeer"] = { 1, 4, -34, 1413 },
			["Frannkytv|shekzeer"] = { 0, 5, -55, 47 },
			["Outerspacé|shekzeer"] = { 1, 4, 21, 18 },
			["Biggestegoeu|shekzeer"] = { 2, 2, -17, 46 },
			["Gitrdone|shekzeer"] = { 1, 3, -10, 208 },
			["Rainbowrïder|shekzeer"] = { 1, 3, -7, 207 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -20, 125 },
			["Sumtinrother|shekzeer"] = { 0, 3, -20, 142 },
			["Smashbangz|shekzeer"] = { 1, 1, 22, 47 },
			["Satåna|shekzeer"] = { 1, 0, 7, 232 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 7, 232 },
			["Vercettixx|shekzeer"] = { 1, 0, 2, 213 },
		},
	},
}

