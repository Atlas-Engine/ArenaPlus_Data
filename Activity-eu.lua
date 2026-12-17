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
	built = 1797544825,
	builtText = "2026-12-17 05:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Andysgone|shekzeer"] = { 6, 6, 6, 20 },
			["Kobra|shekzeer"] = { 6, 6, 6, 21 },
			["Mythrugun|garalon"] = { 6, 5, 17, 14 },
			["Tsukuyommi|garalon"] = { 6, 5, 17, 15 },
			["Cõmbustz|shekzeer"] = { 1, 5, -27, 47 },
			["Rainbowrider|shekzeer"] = { 1, 5, -28, 46 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -20, 5 },
			["Sumtinrother|shekzeer"] = { 0, 3, -20, 22 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Mythrugun|garalon"] = { 8, 6, 24, 14 },
			["Tsukuyommi|garalon"] = { 8, 6, 24, 15 },
			["Andysgone|shekzeer"] = { 6, 6, 6, 20 },
			["Kobra|shekzeer"] = { 6, 6, 6, 21 },
			["Cõmbustz|shekzeer"] = { 2, 6, -21, 47 },
			["Rainbowrider|shekzeer"] = { 2, 6, -22, 46 },
			["Gitrdone|shekzeer"] = { 1, 3, -10, 88 },
			["Rainbowrïder|shekzeer"] = { 1, 3, -7, 87 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -20, 5 },
			["Sumtinrother|shekzeer"] = { 0, 3, -20, 22 },
			["Biggestegoeu|shekzeer"] = { 0, 1, -10, 118 },
			["Satåna|shekzeer"] = { 1, 0, 7, 112 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 7, 112 },
			["Vercettixx|shekzeer"] = { 1, 0, 2, 93 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Mythrugun|garalon"] = { 8, 6, 24, 14 },
			["Tsukuyommi|garalon"] = { 8, 6, 24, 15 },
			["Andysgone|shekzeer"] = { 6, 6, 6, 20 },
			["Kobra|shekzeer"] = { 6, 6, 6, 21 },
			["Cõmbustz|shekzeer"] = { 2, 6, -21, 47 },
			["Rainbowrider|shekzeer"] = { 2, 6, -22, 46 },
			["Gitrdone|shekzeer"] = { 1, 3, -10, 88 },
			["Rainbowrïder|shekzeer"] = { 1, 3, -7, 87 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -20, 5 },
			["Sumtinrother|shekzeer"] = { 0, 3, -20, 22 },
			["Biggestegoeu|shekzeer"] = { 0, 1, -10, 118 },
			["Satåna|shekzeer"] = { 1, 0, 7, 112 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 7, 112 },
			["Vercettixx|shekzeer"] = { 1, 0, 2, 93 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mythrugun|garalon"] = { 8, 6, 24, 14 },
			["Tsukuyommi|garalon"] = { 8, 6, 24, 15 },
			["Andysgone|shekzeer"] = { 6, 6, 6, 20 },
			["Kobra|shekzeer"] = { 6, 6, 6, 21 },
			["Cõmbustz|shekzeer"] = { 2, 6, -21, 47 },
			["Rainbowrider|shekzeer"] = { 2, 6, -22, 46 },
			["Gitrdone|shekzeer"] = { 1, 3, -10, 88 },
			["Rainbowrïder|shekzeer"] = { 1, 3, -7, 87 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -20, 5 },
			["Sumtinrother|shekzeer"] = { 0, 3, -20, 22 },
			["Biggestegoeu|shekzeer"] = { 0, 1, -10, 118 },
			["Satåna|shekzeer"] = { 1, 0, 7, 112 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 7, 112 },
			["Vercettixx|shekzeer"] = { 1, 0, 2, 93 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mythrugun|garalon"] = { 8, 6, 24, 14 },
			["ßonnießlue|shekzeer"] = { 7, 7, -21, 1271 },
			["Taillung|shekzeer"] = { 7, 7, -34, 1271 },
			["Tsukuyommi|garalon"] = { 8, 6, 24, 15 },
			["Andysgone|shekzeer"] = { 6, 6, 6, 20 },
			["Kobra|shekzeer"] = { 6, 6, 6, 21 },
			["Twarlx|shekzeer"] = { 7, 4, 13, 1256 },
			["Aereus|shekzeer"] = { 7, 1, 28, 1256 },
			["Cõmbustz|shekzeer"] = { 2, 6, -21, 47 },
			["Rainbowrider|shekzeer"] = { 2, 6, -22, 46 },
			["Angrycubanx|shekzeer"] = { 1, 4, -36, 1294 },
			["Bláckwarrior|shekzeer"] = { 1, 4, -34, 1293 },
			["Gitrdone|shekzeer"] = { 1, 3, -10, 88 },
			["Outerspacé|shekzeer"] = { 2, 2, 40, 1326 },
			["Rainbowrïder|shekzeer"] = { 1, 3, -7, 87 },
			["Smashbangz|shekzeer"] = { 2, 2, 43, 1325 },
			["Ilir|everlook"] = { 1, 2, -11, 1366 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -20, 5 },
			["Sumtinrother|shekzeer"] = { 0, 3, -20, 22 },
			["Biggestegoeu|shekzeer"] = { 0, 1, -10, 118 },
			["Hasunimi|hoptallus"] = { 0, 1, -4, 1401 },
			["Lohja|hoptallus"] = { 0, 1, 0, 1401 },
			["Lunkkaa|hoptallus"] = { 0, 1, -2, 1396 },
			["Satåna|shekzeer"] = { 1, 0, 7, 112 },
			["Sossos|hoptallus"] = { 0, 1, -4, 1395 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 7, 112 },
			["Vercettixx|shekzeer"] = { 1, 0, 2, 93 },
		},
	},
}

