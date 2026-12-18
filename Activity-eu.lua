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
	built = 1797562828,
	builtText = "2026-12-17 10:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 1, 0, 5, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 2, 1, -8, 172 },
			["Smashbangz|shekzeer"] = { 0, 3, 0, 166 },
			["Kream|shekzeer"] = { 1, 0, 5, 46 },
			["Zïpzïpzåpzåp|shekzeer"] = { 1, 0, 13, 156 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 15, 13, -46, 220 },
			["Andysgone|shekzeer"] = { 6, 6, 6, 320 },
			["Kobra|shekzeer"] = { 6, 6, 6, 321 },
			["Karnex|shekzeer"] = { 7, 4, 24, 226 },
			["Mythrugun|garalon"] = { 6, 5, 17, 314 },
			["Tsukuyommi|garalon"] = { 6, 5, 17, 315 },
			["Brazqrx|shekzeer"] = { 6, 4, 11, 287 },
			["Doublecheese|shekzeer"] = { 6, 4, -2, 286 },
			["Blyatmanx|shekzeer"] = { 6, 3, 51, 232 },
			["Doublebust|shekzeer"] = { 6, 3, 46, 232 },
			["Rp|shekzeer"] = { 4, 3, 43, 218 },
			["ßonnießlue|shekzeer"] = { 5, 2, -8, 270 },
			["Biggestegoeu|shekzeer"] = { 4, 2, -15, 172 },
			["Cõmbustz|shekzeer"] = { 1, 5, -27, 347 },
			["Rainbowrider|shekzeer"] = { 1, 5, -28, 346 },
			["Frannkytv|shekzeer"] = { 0, 5, -55, 226 },
			["Outerspacé|shekzeer"] = { 1, 4, 21, 198 },
			["Smashbangz|shekzeer"] = { 1, 4, 22, 166 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -20, 305 },
			["Sumtinrother|shekzeer"] = { 0, 3, -20, 322 },
			["Kream|shekzeer"] = { 1, 0, 5, 46 },
			["Zïpzïpzåpzåp|shekzeer"] = { 1, 0, 13, 156 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 15, 13, -46, 220 },
			["Mythrugun|garalon"] = { 8, 6, 24, 314 },
			["Tsukuyommi|garalon"] = { 8, 6, 24, 315 },
			["Andysgone|shekzeer"] = { 6, 6, 6, 320 },
			["Kobra|shekzeer"] = { 6, 6, 6, 321 },
			["Karnex|shekzeer"] = { 7, 4, 24, 226 },
			["Brazqrx|shekzeer"] = { 6, 4, 11, 287 },
			["Doublecheese|shekzeer"] = { 6, 4, -2, 286 },
			["Blyatmanx|shekzeer"] = { 6, 3, 51, 232 },
			["Doublebust|shekzeer"] = { 6, 3, 46, 232 },
			["Cõmbustz|shekzeer"] = { 2, 6, -21, 347 },
			["Rainbowrider|shekzeer"] = { 2, 6, -22, 346 },
			["Biggestegoeu|shekzeer"] = { 4, 3, -25, 172 },
			["Rp|shekzeer"] = { 4, 3, 43, 218 },
			["ßonnießlue|shekzeer"] = { 5, 2, -8, 270 },
			["Frannkytv|shekzeer"] = { 0, 5, -55, 226 },
			["Outerspacé|shekzeer"] = { 1, 4, 21, 198 },
			["Smashbangz|shekzeer"] = { 1, 4, 22, 166 },
			["Gitrdone|shekzeer"] = { 1, 3, -10, 388 },
			["Rainbowrïder|shekzeer"] = { 1, 3, -7, 387 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -20, 305 },
			["Sumtinrother|shekzeer"] = { 0, 3, -20, 322 },
			["Kream|shekzeer"] = { 1, 0, 5, 46 },
			["Satåna|shekzeer"] = { 1, 0, 7, 412 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 7, 412 },
			["Vercettixx|shekzeer"] = { 1, 0, 2, 393 },
			["Zïpzïpzåpzåp|shekzeer"] = { 1, 0, 13, 156 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 15, 13, -46, 220 },
			["Mythrugun|garalon"] = { 8, 6, 24, 314 },
			["Tsukuyommi|garalon"] = { 8, 6, 24, 315 },
			["Andysgone|shekzeer"] = { 6, 6, 6, 320 },
			["Kobra|shekzeer"] = { 6, 6, 6, 321 },
			["Karnex|shekzeer"] = { 7, 4, 24, 226 },
			["Brazqrx|shekzeer"] = { 6, 4, 11, 287 },
			["Doublecheese|shekzeer"] = { 6, 4, -2, 286 },
			["Blyatmanx|shekzeer"] = { 6, 3, 51, 232 },
			["Doublebust|shekzeer"] = { 6, 3, 46, 232 },
			["Cõmbustz|shekzeer"] = { 2, 6, -21, 347 },
			["Rainbowrider|shekzeer"] = { 2, 6, -22, 346 },
			["Biggestegoeu|shekzeer"] = { 4, 3, -25, 172 },
			["Rp|shekzeer"] = { 4, 3, 43, 218 },
			["ßonnießlue|shekzeer"] = { 5, 2, -8, 270 },
			["Frannkytv|shekzeer"] = { 0, 5, -55, 226 },
			["Outerspacé|shekzeer"] = { 1, 4, 21, 198 },
			["Smashbangz|shekzeer"] = { 1, 4, 22, 166 },
			["Gitrdone|shekzeer"] = { 1, 3, -10, 388 },
			["Rainbowrïder|shekzeer"] = { 1, 3, -7, 387 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -20, 305 },
			["Sumtinrother|shekzeer"] = { 0, 3, -20, 322 },
			["Kream|shekzeer"] = { 1, 0, 5, 46 },
			["Satåna|shekzeer"] = { 1, 0, 7, 412 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 7, 412 },
			["Vercettixx|shekzeer"] = { 1, 0, 2, 393 },
			["Zïpzïpzåpzåp|shekzeer"] = { 1, 0, 13, 156 },
		},
	},
}

