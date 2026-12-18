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
	built = 1797566426,
	builtText = "2026-12-17 11:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 1, 0, 5, 106 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 15, 13, -46, 280 },
			["Karnex|shekzeer"] = { 7, 4, 24, 286 },
			["Brazqrx|shekzeer"] = { 6, 4, 11, 347 },
			["Doublecheese|shekzeer"] = { 6, 4, -2, 346 },
			["Blyatmanx|shekzeer"] = { 6, 3, 51, 292 },
			["Doublebust|shekzeer"] = { 6, 3, 46, 292 },
			["Rp|shekzeer"] = { 4, 3, 43, 278 },
			["ßonnießlue|shekzeer"] = { 5, 2, -8, 330 },
			["Biggestegoeu|shekzeer"] = { 4, 2, -15, 232 },
			["Frannkytv|shekzeer"] = { 0, 5, -55, 286 },
			["Outerspacé|shekzeer"] = { 1, 4, 21, 258 },
			["Smashbangz|shekzeer"] = { 1, 4, 22, 226 },
			["Kream|shekzeer"] = { 1, 0, 5, 106 },
			["Zïpzïpzåpzåp|shekzeer"] = { 1, 0, 13, 216 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 15, 13, -46, 280 },
			["Mythrugun|garalon"] = { 8, 6, 24, 374 },
			["Tsukuyommi|garalon"] = { 8, 6, 24, 375 },
			["Andysgone|shekzeer"] = { 6, 6, 6, 380 },
			["Kobra|shekzeer"] = { 6, 6, 6, 381 },
			["Karnex|shekzeer"] = { 7, 4, 24, 286 },
			["Brazqrx|shekzeer"] = { 6, 4, 11, 347 },
			["Doublecheese|shekzeer"] = { 6, 4, -2, 346 },
			["Blyatmanx|shekzeer"] = { 6, 3, 51, 292 },
			["Doublebust|shekzeer"] = { 6, 3, 46, 292 },
			["Cõmbustz|shekzeer"] = { 2, 6, -21, 407 },
			["Rainbowrider|shekzeer"] = { 2, 6, -22, 406 },
			["Biggestegoeu|shekzeer"] = { 4, 3, -25, 232 },
			["Rp|shekzeer"] = { 4, 3, 43, 278 },
			["ßonnießlue|shekzeer"] = { 5, 2, -8, 330 },
			["Frannkytv|shekzeer"] = { 0, 5, -55, 286 },
			["Outerspacé|shekzeer"] = { 1, 4, 21, 258 },
			["Smashbangz|shekzeer"] = { 1, 4, 22, 226 },
			["Gitrdone|shekzeer"] = { 1, 3, -10, 448 },
			["Rainbowrïder|shekzeer"] = { 1, 3, -7, 447 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -20, 365 },
			["Sumtinrother|shekzeer"] = { 0, 3, -20, 382 },
			["Kream|shekzeer"] = { 1, 0, 5, 106 },
			["Satåna|shekzeer"] = { 1, 0, 7, 472 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 7, 472 },
			["Vercettixx|shekzeer"] = { 1, 0, 2, 453 },
			["Zïpzïpzåpzåp|shekzeer"] = { 1, 0, 13, 216 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 15, 13, -46, 280 },
			["Mythrugun|garalon"] = { 8, 6, 24, 374 },
			["Tsukuyommi|garalon"] = { 8, 6, 24, 375 },
			["Andysgone|shekzeer"] = { 6, 6, 6, 380 },
			["Kobra|shekzeer"] = { 6, 6, 6, 381 },
			["Karnex|shekzeer"] = { 7, 4, 24, 286 },
			["Brazqrx|shekzeer"] = { 6, 4, 11, 347 },
			["Doublecheese|shekzeer"] = { 6, 4, -2, 346 },
			["Blyatmanx|shekzeer"] = { 6, 3, 51, 292 },
			["Doublebust|shekzeer"] = { 6, 3, 46, 292 },
			["Cõmbustz|shekzeer"] = { 2, 6, -21, 407 },
			["Rainbowrider|shekzeer"] = { 2, 6, -22, 406 },
			["Biggestegoeu|shekzeer"] = { 4, 3, -25, 232 },
			["Rp|shekzeer"] = { 4, 3, 43, 278 },
			["ßonnießlue|shekzeer"] = { 5, 2, -8, 330 },
			["Frannkytv|shekzeer"] = { 0, 5, -55, 286 },
			["Outerspacé|shekzeer"] = { 1, 4, 21, 258 },
			["Smashbangz|shekzeer"] = { 1, 4, 22, 226 },
			["Gitrdone|shekzeer"] = { 1, 3, -10, 448 },
			["Rainbowrïder|shekzeer"] = { 1, 3, -7, 447 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -20, 365 },
			["Sumtinrother|shekzeer"] = { 0, 3, -20, 382 },
			["Kream|shekzeer"] = { 1, 0, 5, 106 },
			["Satåna|shekzeer"] = { 1, 0, 7, 472 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 7, 472 },
			["Vercettixx|shekzeer"] = { 1, 0, 2, 453 },
			["Zïpzïpzåpzåp|shekzeer"] = { 1, 0, 13, 216 },
		},
	},
}

