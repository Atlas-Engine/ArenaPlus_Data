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
	built = 1797548426,
	builtText = "2026-12-17 06:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 6, 4, 11, 47 },
			["Doublecheese|shekzeer"] = { 6, 4, -2, 46 },
			["ßonnießlue|shekzeer"] = { 5, 2, -8, 30 },
			["Frannkytv|shekzeer"] = { 0, 3, -38, 46 },
			["Outerspacé|shekzeer"] = { 0, 1, 0, 14 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Mythrugun|garalon"] = { 8, 6, 24, 74 },
			["Tsukuyommi|garalon"] = { 8, 6, 24, 75 },
			["Andysgone|shekzeer"] = { 6, 6, 6, 80 },
			["Kobra|shekzeer"] = { 6, 6, 6, 81 },
			["Brazqrx|shekzeer"] = { 6, 4, 11, 47 },
			["Doublecheese|shekzeer"] = { 6, 4, -2, 46 },
			["Cõmbustz|shekzeer"] = { 2, 6, -21, 107 },
			["Rainbowrider|shekzeer"] = { 2, 6, -22, 106 },
			["ßonnießlue|shekzeer"] = { 5, 2, -8, 30 },
			["Gitrdone|shekzeer"] = { 1, 3, -10, 148 },
			["Rainbowrïder|shekzeer"] = { 1, 3, -7, 147 },
			["Frannkytv|shekzeer"] = { 0, 3, -38, 46 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -20, 65 },
			["Sumtinrother|shekzeer"] = { 0, 3, -20, 82 },
			["Biggestegoeu|shekzeer"] = { 0, 1, -10, 178 },
			["Outerspacé|shekzeer"] = { 0, 1, 0, 14 },
			["Satåna|shekzeer"] = { 1, 0, 7, 172 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 7, 172 },
			["Vercettixx|shekzeer"] = { 1, 0, 2, 153 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Mythrugun|garalon"] = { 8, 6, 24, 74 },
			["Tsukuyommi|garalon"] = { 8, 6, 24, 75 },
			["Andysgone|shekzeer"] = { 6, 6, 6, 80 },
			["Kobra|shekzeer"] = { 6, 6, 6, 81 },
			["Brazqrx|shekzeer"] = { 6, 4, 11, 47 },
			["Doublecheese|shekzeer"] = { 6, 4, -2, 46 },
			["Cõmbustz|shekzeer"] = { 2, 6, -21, 107 },
			["Rainbowrider|shekzeer"] = { 2, 6, -22, 106 },
			["ßonnießlue|shekzeer"] = { 5, 2, -8, 30 },
			["Gitrdone|shekzeer"] = { 1, 3, -10, 148 },
			["Rainbowrïder|shekzeer"] = { 1, 3, -7, 147 },
			["Frannkytv|shekzeer"] = { 0, 3, -38, 46 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -20, 65 },
			["Sumtinrother|shekzeer"] = { 0, 3, -20, 82 },
			["Biggestegoeu|shekzeer"] = { 0, 1, -10, 178 },
			["Outerspacé|shekzeer"] = { 0, 1, 0, 14 },
			["Satåna|shekzeer"] = { 1, 0, 7, 172 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 7, 172 },
			["Vercettixx|shekzeer"] = { 1, 0, 2, 153 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mythrugun|garalon"] = { 8, 6, 24, 74 },
			["Tsukuyommi|garalon"] = { 8, 6, 24, 75 },
			["Andysgone|shekzeer"] = { 6, 6, 6, 80 },
			["Kobra|shekzeer"] = { 6, 6, 6, 81 },
			["Brazqrx|shekzeer"] = { 6, 4, 11, 47 },
			["Doublecheese|shekzeer"] = { 6, 4, -2, 46 },
			["Cõmbustz|shekzeer"] = { 2, 6, -21, 107 },
			["Rainbowrider|shekzeer"] = { 2, 6, -22, 106 },
			["ßonnießlue|shekzeer"] = { 5, 2, -8, 30 },
			["Gitrdone|shekzeer"] = { 1, 3, -10, 148 },
			["Rainbowrïder|shekzeer"] = { 1, 3, -7, 147 },
			["Frannkytv|shekzeer"] = { 0, 3, -38, 46 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -20, 65 },
			["Sumtinrother|shekzeer"] = { 0, 3, -20, 82 },
			["Biggestegoeu|shekzeer"] = { 0, 1, -10, 178 },
			["Outerspacé|shekzeer"] = { 0, 1, 0, 14 },
			["Satåna|shekzeer"] = { 1, 0, 7, 172 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 7, 172 },
			["Vercettixx|shekzeer"] = { 1, 0, 2, 153 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["ßonnießlue|shekzeer"] = { 10, 7, -26, 30 },
			["Mythrugun|garalon"] = { 8, 6, 24, 74 },
			["Taillung|shekzeer"] = { 7, 7, -34, 1331 },
			["Tsukuyommi|garalon"] = { 8, 6, 24, 75 },
			["Andysgone|shekzeer"] = { 6, 6, 6, 80 },
			["Kobra|shekzeer"] = { 6, 6, 6, 81 },
			["Twarlx|shekzeer"] = { 7, 4, 13, 1316 },
			["Brazqrx|shekzeer"] = { 6, 4, 11, 47 },
			["Doublecheese|shekzeer"] = { 6, 4, -2, 46 },
			["Aereus|shekzeer"] = { 7, 1, 28, 1316 },
			["Cõmbustz|shekzeer"] = { 2, 6, -21, 107 },
			["Rainbowrider|shekzeer"] = { 2, 6, -22, 106 },
			["Angrycubanx|shekzeer"] = { 1, 4, -36, 1354 },
			["Bláckwarrior|shekzeer"] = { 1, 4, -34, 1353 },
			["Outerspacé|shekzeer"] = { 2, 3, 40, 14 },
			["Gitrdone|shekzeer"] = { 1, 3, -10, 148 },
			["Rainbowrïder|shekzeer"] = { 1, 3, -7, 147 },
			["Smashbangz|shekzeer"] = { 2, 2, 43, 1385 },
			["Frannkytv|shekzeer"] = { 0, 3, -38, 46 },
			["Ilir|everlook"] = { 1, 2, -11, 1426 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -20, 65 },
			["Sumtinrother|shekzeer"] = { 0, 3, -20, 82 },
			["Biggestegoeu|shekzeer"] = { 0, 1, -10, 178 },
			["Satåna|shekzeer"] = { 1, 0, 7, 172 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 7, 172 },
			["Vercettixx|shekzeer"] = { 1, 0, 2, 153 },
		},
	},
}

