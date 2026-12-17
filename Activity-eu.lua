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
	built = 1797541228,
	builtText = "2026-12-17 04:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Gitrdone|shekzeer"] = { 1, 3, -10, 28 },
			["Rainbowrïder|shekzeer"] = { 1, 3, -7, 27 },
			["Mythrugun|garalon"] = { 2, 1, 7, 46 },
			["Tsukuyommi|garalon"] = { 2, 1, 7, 46 },
			["Cõmbustz|shekzeer"] = { 1, 1, 6, 57 },
			["Rainbowrider|shekzeer"] = { 1, 1, 6, 57 },
			["Biggestegoeu|shekzeer"] = { 0, 1, -10, 58 },
			["Satåna|shekzeer"] = { 1, 0, 7, 52 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 7, 52 },
			["Vercettixx|shekzeer"] = { 1, 0, 2, 33 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Gitrdone|shekzeer"] = { 1, 3, -10, 28 },
			["Rainbowrïder|shekzeer"] = { 1, 3, -7, 27 },
			["Mythrugun|garalon"] = { 2, 1, 7, 46 },
			["Tsukuyommi|garalon"] = { 2, 1, 7, 46 },
			["Cõmbustz|shekzeer"] = { 1, 1, 6, 57 },
			["Rainbowrider|shekzeer"] = { 1, 1, 6, 57 },
			["Biggestegoeu|shekzeer"] = { 0, 1, -10, 58 },
			["Satåna|shekzeer"] = { 1, 0, 7, 52 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 7, 52 },
			["Vercettixx|shekzeer"] = { 1, 0, 2, 33 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gitrdone|shekzeer"] = { 1, 3, -10, 28 },
			["Rainbowrïder|shekzeer"] = { 1, 3, -7, 27 },
			["Mythrugun|garalon"] = { 2, 1, 7, 46 },
			["Tsukuyommi|garalon"] = { 2, 1, 7, 46 },
			["Cõmbustz|shekzeer"] = { 1, 1, 6, 57 },
			["Rainbowrider|shekzeer"] = { 1, 1, 6, 57 },
			["Biggestegoeu|shekzeer"] = { 0, 1, -10, 58 },
			["Satåna|shekzeer"] = { 1, 0, 7, 52 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 7, 52 },
			["Vercettixx|shekzeer"] = { 1, 0, 2, 33 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gitrdone|shekzeer"] = { 1, 3, -10, 28 },
			["Rainbowrïder|shekzeer"] = { 1, 3, -7, 27 },
			["Mythrugun|garalon"] = { 2, 1, 7, 46 },
			["Tsukuyommi|garalon"] = { 2, 1, 7, 46 },
			["Cõmbustz|shekzeer"] = { 1, 1, 6, 57 },
			["Rainbowrider|shekzeer"] = { 1, 1, 6, 57 },
			["Biggestegoeu|shekzeer"] = { 0, 1, -10, 58 },
			["Satåna|shekzeer"] = { 1, 0, 7, 52 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 7, 52 },
			["Vercettixx|shekzeer"] = { 1, 0, 2, 33 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["ßonnießlue|shekzeer"] = { 7, 7, -21, 1211 },
			["Taillung|shekzeer"] = { 7, 7, -34, 1211 },
			["Aereus|shekzeer"] = { 8, 3, 5, 1196 },
			["Twarlx|shekzeer"] = { 7, 4, 13, 1196 },
			["Angrycubanx|shekzeer"] = { 1, 4, -36, 1234 },
			["Bláckwarrior|shekzeer"] = { 1, 4, -34, 1233 },
			["Gitrdone|shekzeer"] = { 1, 4, -12, 28 },
			["Rainbowrïder|shekzeer"] = { 1, 4, -8, 27 },
			["Outerspacé|shekzeer"] = { 2, 2, 40, 1267 },
			["Smashbangz|shekzeer"] = { 2, 2, 43, 1265 },
			["Ilir|everlook"] = { 1, 2, -11, 1306 },
			["Mythrugun|garalon"] = { 2, 1, 7, 46 },
			["Tsukuyommi|garalon"] = { 2, 1, 7, 46 },
			["Cõmbustz|shekzeer"] = { 1, 1, 6, 57 },
			["Rainbowrider|shekzeer"] = { 1, 1, 6, 57 },
			["Satåna|shekzeer"] = { 2, 0, 13, 52 },
			["Vêrcêttîx|shekzeer"] = { 2, 0, 13, 52 },
			["Biggestegoeu|shekzeer"] = { 0, 1, -10, 58 },
			["Hasunimi|hoptallus"] = { 0, 1, -4, 1341 },
			["Lohja|hoptallus"] = { 0, 1, 0, 1341 },
			["Lunkkaa|hoptallus"] = { 0, 1, -2, 1336 },
			["Skyráw|shekzeer"] = { 0, 1, -11, 1417 },
			["Sossos|hoptallus"] = { 0, 1, -4, 1335 },
			["Vercettixx|shekzeer"] = { 1, 0, 2, 33 },
		},
	},
}

