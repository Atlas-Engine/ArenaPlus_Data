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
	built = 1797555631,
	builtText = "2026-12-17 08:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 2, 1, -8, 53 },
			["Smashbangz|shekzeer"] = { 0, 3, 0, 46 },
			["Zïpzïpzåpzåp|shekzeer"] = { 1, 0, 13, 36 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 15, 13, -46, 100 },
			["Karnex|shekzeer"] = { 7, 4, 24, 107 },
			["Brazqrx|shekzeer"] = { 6, 4, 11, 167 },
			["Doublecheese|shekzeer"] = { 6, 4, -2, 166 },
			["Blyatmanx|shekzeer"] = { 6, 3, 51, 112 },
			["Doublebust|shekzeer"] = { 6, 3, 46, 112 },
			["Rp|shekzeer"] = { 4, 3, 43, 98 },
			["ßonnießlue|shekzeer"] = { 5, 2, -8, 150 },
			["Biggestegoeu|shekzeer"] = { 4, 2, -15, 53 },
			["Frannkytv|shekzeer"] = { 0, 5, -55, 107 },
			["Outerspacé|shekzeer"] = { 1, 4, 21, 78 },
			["Smashbangz|shekzeer"] = { 1, 4, 22, 46 },
			["Zïpzïpzåpzåp|shekzeer"] = { 1, 0, 13, 36 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 15, 13, -46, 100 },
			["Mythrugun|garalon"] = { 8, 6, 24, 194 },
			["Tsukuyommi|garalon"] = { 8, 6, 24, 195 },
			["Andysgone|shekzeer"] = { 6, 6, 6, 200 },
			["Kobra|shekzeer"] = { 6, 6, 6, 201 },
			["Karnex|shekzeer"] = { 7, 4, 24, 107 },
			["Brazqrx|shekzeer"] = { 6, 4, 11, 167 },
			["Doublecheese|shekzeer"] = { 6, 4, -2, 166 },
			["Blyatmanx|shekzeer"] = { 6, 3, 51, 112 },
			["Doublebust|shekzeer"] = { 6, 3, 46, 112 },
			["Cõmbustz|shekzeer"] = { 2, 6, -21, 227 },
			["Rainbowrider|shekzeer"] = { 2, 6, -22, 226 },
			["Biggestegoeu|shekzeer"] = { 4, 3, -25, 53 },
			["Rp|shekzeer"] = { 4, 3, 43, 98 },
			["ßonnießlue|shekzeer"] = { 5, 2, -8, 150 },
			["Frannkytv|shekzeer"] = { 0, 5, -55, 107 },
			["Outerspacé|shekzeer"] = { 1, 4, 21, 78 },
			["Smashbangz|shekzeer"] = { 1, 4, 22, 46 },
			["Gitrdone|shekzeer"] = { 1, 3, -10, 268 },
			["Rainbowrïder|shekzeer"] = { 1, 3, -7, 267 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -20, 185 },
			["Sumtinrother|shekzeer"] = { 0, 3, -20, 202 },
			["Satåna|shekzeer"] = { 1, 0, 7, 292 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 7, 292 },
			["Vercettixx|shekzeer"] = { 1, 0, 2, 273 },
			["Zïpzïpzåpzåp|shekzeer"] = { 1, 0, 13, 36 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 15, 13, -46, 100 },
			["Mythrugun|garalon"] = { 8, 6, 24, 194 },
			["Tsukuyommi|garalon"] = { 8, 6, 24, 195 },
			["Andysgone|shekzeer"] = { 6, 6, 6, 200 },
			["Kobra|shekzeer"] = { 6, 6, 6, 201 },
			["Karnex|shekzeer"] = { 7, 4, 24, 107 },
			["Brazqrx|shekzeer"] = { 6, 4, 11, 167 },
			["Doublecheese|shekzeer"] = { 6, 4, -2, 166 },
			["Blyatmanx|shekzeer"] = { 6, 3, 51, 112 },
			["Doublebust|shekzeer"] = { 6, 3, 46, 112 },
			["Cõmbustz|shekzeer"] = { 2, 6, -21, 227 },
			["Rainbowrider|shekzeer"] = { 2, 6, -22, 226 },
			["Biggestegoeu|shekzeer"] = { 4, 3, -25, 53 },
			["Rp|shekzeer"] = { 4, 3, 43, 98 },
			["ßonnießlue|shekzeer"] = { 5, 2, -8, 150 },
			["Frannkytv|shekzeer"] = { 0, 5, -55, 107 },
			["Outerspacé|shekzeer"] = { 1, 4, 21, 78 },
			["Smashbangz|shekzeer"] = { 1, 4, 22, 46 },
			["Gitrdone|shekzeer"] = { 1, 3, -10, 268 },
			["Rainbowrïder|shekzeer"] = { 1, 3, -7, 267 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -20, 185 },
			["Sumtinrother|shekzeer"] = { 0, 3, -20, 202 },
			["Satåna|shekzeer"] = { 1, 0, 7, 292 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 7, 292 },
			["Vercettixx|shekzeer"] = { 1, 0, 2, 273 },
			["Zïpzïpzåpzåp|shekzeer"] = { 1, 0, 13, 36 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 15, 13, -46, 100 },
			["Mythrugun|garalon"] = { 8, 6, 24, 194 },
			["Tsukuyommi|garalon"] = { 8, 6, 24, 195 },
			["Andysgone|shekzeer"] = { 6, 6, 6, 200 },
			["Kobra|shekzeer"] = { 6, 6, 6, 201 },
			["Karnex|shekzeer"] = { 7, 4, 24, 107 },
			["Twarlx|shekzeer"] = { 7, 4, 13, 1436 },
			["Brazqrx|shekzeer"] = { 6, 4, 11, 167 },
			["Doublecheese|shekzeer"] = { 6, 4, -2, 166 },
			["Blyatmanx|shekzeer"] = { 6, 3, 51, 112 },
			["Doublebust|shekzeer"] = { 6, 3, 46, 112 },
			["Cõmbustz|shekzeer"] = { 2, 6, -21, 227 },
			["Rainbowrider|shekzeer"] = { 2, 6, -22, 226 },
			["Biggestegoeu|shekzeer"] = { 4, 3, -25, 53 },
			["Rp|shekzeer"] = { 4, 3, 43, 98 },
			["ßonnießlue|shekzeer"] = { 5, 2, -8, 150 },
			["Aereus|shekzeer"] = { 5, 1, 12, 1437 },
			["Frannkytv|shekzeer"] = { 0, 5, -55, 107 },
			["Outerspacé|shekzeer"] = { 1, 4, 21, 78 },
			["Smashbangz|shekzeer"] = { 1, 4, 22, 46 },
			["Gitrdone|shekzeer"] = { 1, 3, -10, 268 },
			["Rainbowrïder|shekzeer"] = { 1, 3, -7, 267 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -20, 185 },
			["Sumtinrother|shekzeer"] = { 0, 3, -20, 202 },
			["Satåna|shekzeer"] = { 1, 0, 7, 292 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 7, 292 },
			["Vercettixx|shekzeer"] = { 1, 0, 2, 273 },
			["Zïpzïpzåpzåp|shekzeer"] = { 1, 0, 13, 36 },
		},
	},
}

