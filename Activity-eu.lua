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
	built = 1797559227,
	builtText = "2026-12-17 09:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 15, 13, -46, 160 },
			["Karnex|shekzeer"] = { 7, 4, 24, 166 },
			["Blyatmanx|shekzeer"] = { 6, 3, 51, 172 },
			["Doublebust|shekzeer"] = { 6, 3, 46, 172 },
			["Rp|shekzeer"] = { 4, 3, 43, 158 },
			["Biggestegoeu|shekzeer"] = { 4, 2, -15, 112 },
			["Smashbangz|shekzeer"] = { 1, 4, 22, 106 },
			["Outerspacé|shekzeer"] = { 1, 3, 21, 138 },
			["Frannkytv|shekzeer"] = { 0, 2, -17, 166 },
			["Zïpzïpzåpzåp|shekzeer"] = { 1, 0, 13, 96 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 15, 13, -46, 160 },
			["Mythrugun|garalon"] = { 8, 6, 24, 254 },
			["Tsukuyommi|garalon"] = { 8, 6, 24, 255 },
			["Andysgone|shekzeer"] = { 6, 6, 6, 260 },
			["Kobra|shekzeer"] = { 6, 6, 6, 261 },
			["Karnex|shekzeer"] = { 7, 4, 24, 166 },
			["Brazqrx|shekzeer"] = { 6, 4, 11, 227 },
			["Doublecheese|shekzeer"] = { 6, 4, -2, 226 },
			["Blyatmanx|shekzeer"] = { 6, 3, 51, 172 },
			["Doublebust|shekzeer"] = { 6, 3, 46, 172 },
			["Cõmbustz|shekzeer"] = { 2, 6, -21, 287 },
			["Rainbowrider|shekzeer"] = { 2, 6, -22, 286 },
			["Biggestegoeu|shekzeer"] = { 4, 3, -25, 112 },
			["Rp|shekzeer"] = { 4, 3, 43, 158 },
			["ßonnießlue|shekzeer"] = { 5, 2, -8, 210 },
			["Frannkytv|shekzeer"] = { 0, 5, -55, 166 },
			["Outerspacé|shekzeer"] = { 1, 4, 21, 138 },
			["Smashbangz|shekzeer"] = { 1, 4, 22, 106 },
			["Gitrdone|shekzeer"] = { 1, 3, -10, 328 },
			["Rainbowrïder|shekzeer"] = { 1, 3, -7, 327 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -20, 245 },
			["Sumtinrother|shekzeer"] = { 0, 3, -20, 262 },
			["Satåna|shekzeer"] = { 1, 0, 7, 352 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 7, 352 },
			["Vercettixx|shekzeer"] = { 1, 0, 2, 333 },
			["Zïpzïpzåpzåp|shekzeer"] = { 1, 0, 13, 96 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 15, 13, -46, 160 },
			["Mythrugun|garalon"] = { 8, 6, 24, 254 },
			["Tsukuyommi|garalon"] = { 8, 6, 24, 255 },
			["Andysgone|shekzeer"] = { 6, 6, 6, 260 },
			["Kobra|shekzeer"] = { 6, 6, 6, 261 },
			["Karnex|shekzeer"] = { 7, 4, 24, 166 },
			["Brazqrx|shekzeer"] = { 6, 4, 11, 227 },
			["Doublecheese|shekzeer"] = { 6, 4, -2, 226 },
			["Blyatmanx|shekzeer"] = { 6, 3, 51, 172 },
			["Doublebust|shekzeer"] = { 6, 3, 46, 172 },
			["Cõmbustz|shekzeer"] = { 2, 6, -21, 287 },
			["Rainbowrider|shekzeer"] = { 2, 6, -22, 286 },
			["Biggestegoeu|shekzeer"] = { 4, 3, -25, 112 },
			["Rp|shekzeer"] = { 4, 3, 43, 158 },
			["ßonnießlue|shekzeer"] = { 5, 2, -8, 210 },
			["Frannkytv|shekzeer"] = { 0, 5, -55, 166 },
			["Outerspacé|shekzeer"] = { 1, 4, 21, 138 },
			["Smashbangz|shekzeer"] = { 1, 4, 22, 106 },
			["Gitrdone|shekzeer"] = { 1, 3, -10, 328 },
			["Rainbowrïder|shekzeer"] = { 1, 3, -7, 327 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -20, 245 },
			["Sumtinrother|shekzeer"] = { 0, 3, -20, 262 },
			["Satåna|shekzeer"] = { 1, 0, 7, 352 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 7, 352 },
			["Vercettixx|shekzeer"] = { 1, 0, 2, 333 },
			["Zïpzïpzåpzåp|shekzeer"] = { 1, 0, 13, 96 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 15, 13, -46, 160 },
			["Mythrugun|garalon"] = { 8, 6, 24, 254 },
			["Tsukuyommi|garalon"] = { 8, 6, 24, 255 },
			["Andysgone|shekzeer"] = { 6, 6, 6, 260 },
			["Kobra|shekzeer"] = { 6, 6, 6, 261 },
			["Karnex|shekzeer"] = { 7, 4, 24, 166 },
			["Brazqrx|shekzeer"] = { 6, 4, 11, 227 },
			["Doublecheese|shekzeer"] = { 6, 4, -2, 226 },
			["Blyatmanx|shekzeer"] = { 6, 3, 51, 172 },
			["Doublebust|shekzeer"] = { 6, 3, 46, 172 },
			["Cõmbustz|shekzeer"] = { 2, 6, -21, 287 },
			["Rainbowrider|shekzeer"] = { 2, 6, -22, 286 },
			["Biggestegoeu|shekzeer"] = { 4, 3, -25, 112 },
			["Rp|shekzeer"] = { 4, 3, 43, 158 },
			["ßonnießlue|shekzeer"] = { 5, 2, -8, 210 },
			["Frannkytv|shekzeer"] = { 0, 5, -55, 166 },
			["Outerspacé|shekzeer"] = { 1, 4, 21, 138 },
			["Smashbangz|shekzeer"] = { 1, 4, 22, 106 },
			["Gitrdone|shekzeer"] = { 1, 3, -10, 328 },
			["Rainbowrïder|shekzeer"] = { 1, 3, -7, 327 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -20, 245 },
			["Sumtinrother|shekzeer"] = { 0, 3, -20, 262 },
			["Satåna|shekzeer"] = { 1, 0, 7, 352 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 7, 352 },
			["Vercettixx|shekzeer"] = { 1, 0, 2, 333 },
			["Zïpzïpzåpzåp|shekzeer"] = { 1, 0, 13, 96 },
		},
	},
}

