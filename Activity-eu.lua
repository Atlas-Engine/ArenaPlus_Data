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
	built = 1798070428,
	builtText = "2026-12-23 07:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 11, 10, 52, 54 },
			["Gavno|shekzeer"] = { 15, 2, 66, 21 },
			["ßonnießlue|shekzeer"] = { 15, 2, 66, 21 },
			["Biggestegoeu|shekzeer"] = { 6, 7, -63, 28 },
			["Kream|shekzeer"] = { 5, 8, -9, 46 },
			["Цианидвектор|flamegor"] = { 5, 8, -29, 46 },
			["Ivonsa|garalon"] = { 6, 3, 36, 54 },
			["Madapasaax|shekzeer"] = { 4, 5, -75, 46 },
			["Savexx|shekzeer"] = { 3, 6, -2, 46 },
			["Talbyfirst|shekzeer"] = { 6, 3, 44, 46 },
			["Abdiwallahi|shekzeer"] = { 5, 1, 37, 46 },
			["Karnex|shekzeer"] = { 1, 3, -28, 46 },
			["Jrabbit|shekzeer"] = { 0, 1, -2, 46 },
			["Warox|shekzeer"] = { 0, 1, 0, 55 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 11, 10, 52, 54 },
			["Ivonsa|garalon"] = { 11, 10, 63, 54 },
			["Gavno|shekzeer"] = { 15, 2, 66, 21 },
			["ßonnießlue|shekzeer"] = { 15, 2, 66, 21 },
			["Biggestegoeu|shekzeer"] = { 6, 7, -63, 28 },
			["Kream|shekzeer"] = { 5, 8, -9, 46 },
			["Цианидвектор|flamegor"] = { 5, 8, -29, 46 },
			["Frannkytv|shekzeer"] = { 1, 8, -69, 62 },
			["Madapasaax|shekzeer"] = { 4, 5, -75, 46 },
			["Savexx|shekzeer"] = { 3, 6, -2, 46 },
			["Taillung|shekzeer"] = { 4, 5, -71, 136 },
			["Talbyfirst|shekzeer"] = { 6, 3, 44, 46 },
			["Myk|shekzeer"] = { 1, 6, -34, 70 },
			["Abdiwallahi|shekzeer"] = { 5, 1, 37, 46 },
			["Brazqrx|shekzeer"] = { 4, 2, 31, 165 },
			["Deepfull|shekzeer"] = { 4, 2, 34, 73 },
			["Sixpackpeute|shekzeer"] = { 1, 4, 18, 69 },
			["Derxibro|shekzeer"] = { 1, 3, -31, 177 },
			["Karnex|shekzeer"] = { 1, 3, -28, 46 },
			["Smashbangz|shekzeer"] = { 0, 2, -12, 150 },
			["Commitment|shekzeer"] = { 0, 1, -7, 133 },
			["Jrabbit|shekzeer"] = { 0, 1, -2, 46 },
			["Warox|shekzeer"] = { 0, 1, 0, 55 },
			["Yhwatch|shekzeer"] = { 1, 0, 6, 161 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 11, 10, 52, 54 },
			["Ivonsa|garalon"] = { 11, 10, 63, 54 },
			["Gavno|shekzeer"] = { 15, 2, 66, 21 },
			["ßonnießlue|shekzeer"] = { 15, 2, 66, 21 },
			["Biggestegoeu|shekzeer"] = { 6, 7, -63, 28 },
			["Kream|shekzeer"] = { 5, 8, -9, 46 },
			["Savexx|shekzeer"] = { 5, 8, 11, 46 },
			["Цианидвектор|flamegor"] = { 5, 8, -29, 46 },
			["Madapasaax|shekzeer"] = { 6, 5, -67, 46 },
			["Taillung|shekzeer"] = { 6, 5, -63, 136 },
			["Brazqrx|shekzeer"] = { 5, 5, 8, 165 },
			["Deepfull|shekzeer"] = { 5, 5, 12, 73 },
			["Frannkytv|shekzeer"] = { 1, 8, -69, 62 },
			["Talbyfirst|shekzeer"] = { 6, 3, 44, 46 },
			["Myk|shekzeer"] = { 1, 6, -34, 70 },
			["Abdiwallahi|shekzeer"] = { 5, 1, 37, 46 },
			["Karnex|shekzeer"] = { 2, 4, -27, 46 },
			["Derxibro|shekzeer"] = { 2, 3, -23, 177 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 32, 222 },
			["Sixpackpeute|shekzeer"] = { 1, 4, 18, 69 },
			["Smashbangz|shekzeer"] = { 0, 2, -12, 150 },
			["Commitment|shekzeer"] = { 0, 1, -7, 133 },
			["Jrabbit|shekzeer"] = { 0, 1, -2, 46 },
			["Keyoo|shekzeer"] = { 0, 1, -5, 322 },
			["Warox|shekzeer"] = { 0, 1, 0, 55 },
			["Yhwatch|shekzeer"] = { 1, 0, 6, 161 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 11, 10, 52, 54 },
			["Ivonsa|garalon"] = { 11, 10, 63, 54 },
			["Gavno|shekzeer"] = { 15, 2, 66, 21 },
			["ßonnießlue|shekzeer"] = { 15, 2, 66, 21 },
			["Biggestegoeu|shekzeer"] = { 6, 7, -63, 28 },
			["Kream|shekzeer"] = { 5, 8, -9, 46 },
			["Savexx|shekzeer"] = { 5, 8, 11, 46 },
			["Цианидвектор|flamegor"] = { 5, 8, -29, 46 },
			["Madapasaax|shekzeer"] = { 6, 5, -67, 46 },
			["Taillung|shekzeer"] = { 6, 5, -63, 136 },
			["Brazqrx|shekzeer"] = { 5, 5, 8, 165 },
			["Deepfull|shekzeer"] = { 5, 5, 12, 73 },
			["Frannkytv|shekzeer"] = { 1, 8, -69, 62 },
			["Talbyfirst|shekzeer"] = { 6, 3, 44, 46 },
			["Myk|shekzeer"] = { 1, 6, -34, 70 },
			["Abdiwallahi|shekzeer"] = { 5, 1, 37, 46 },
			["Karnex|shekzeer"] = { 2, 4, -27, 46 },
			["Derxibro|shekzeer"] = { 2, 3, -23, 177 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 32, 222 },
			["Sixpackpeute|shekzeer"] = { 1, 4, 18, 69 },
			["Smashbangz|shekzeer"] = { 0, 2, -12, 150 },
			["Commitment|shekzeer"] = { 0, 1, -7, 133 },
			["Jrabbit|shekzeer"] = { 0, 1, -2, 46 },
			["Keyoo|shekzeer"] = { 0, 1, -5, 322 },
			["Warox|shekzeer"] = { 0, 1, 0, 55 },
			["Yhwatch|shekzeer"] = { 1, 0, 6, 161 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 12, 10, 13, 46 },
			["Цианидвектор|flamegor"] = { 12, 10, -23, 46 },
			["Bozzclqwnx|shekzeer"] = { 11, 10, 52, 54 },
			["Ivonsa|garalon"] = { 11, 10, 63, 54 },
			["Gavno|shekzeer"] = { 15, 2, 66, 21 },
			["ßonnießlue|shekzeer"] = { 15, 2, 66, 21 },
			["Biggestegoeu|shekzeer"] = { 6, 7, -63, 28 },
			["Savexx|shekzeer"] = { 5, 8, 11, 46 },
			["Madapasaax|shekzeer"] = { 6, 5, -67, 46 },
			["Taillung|shekzeer"] = { 6, 5, -63, 136 },
			["Brazqrx|shekzeer"] = { 5, 5, 8, 165 },
			["Deepfull|shekzeer"] = { 5, 5, 12, 73 },
			["Frannkytv|shekzeer"] = { 1, 8, -69, 62 },
			["Talbyfirst|shekzeer"] = { 6, 3, 44, 46 },
			["Вялыйхантер|flamegor"] = { 2, 7, 11, 1408 },
			["Myk|shekzeer"] = { 1, 6, -34, 70 },
			["Abdiwallahi|shekzeer"] = { 5, 1, 37, 46 },
			["Karnex|shekzeer"] = { 2, 4, -27, 46 },
			["Nightstream|hoptallus"] = { 2, 4, 38, 1306 },
			["Derxibro|shekzeer"] = { 2, 3, -23, 177 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 32, 222 },
			["Sixpackpeute|shekzeer"] = { 1, 4, 18, 69 },
			["Zirkniaq|shekzeer"] = { 0, 3, -5, 1306 },
			["Smashbangz|shekzeer"] = { 0, 2, -12, 150 },
			["Commitment|shekzeer"] = { 0, 1, -7, 133 },
			["Jrabbit|shekzeer"] = { 0, 1, -2, 46 },
			["Keyoo|shekzeer"] = { 0, 1, -5, 322 },
			["Mix|shekzeer"] = { 0, 1, 0, 1306 },
			["Warox|shekzeer"] = { 0, 1, 0, 55 },
			["Yhwatch|shekzeer"] = { 1, 0, 6, 161 },
		},
	},
}

