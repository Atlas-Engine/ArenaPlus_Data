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
	built = 1798074025,
	builtText = "2026-12-23 08:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 1, 6, -24, 36 },
			["Цианидвектор|flamegor"] = { 1, 6, -29, 31 },
			["Jaakùx|shekzeer"] = { 3, 3, 55, 15 },
			["Talbyfirst|shekzeer"] = { 3, 2, 11, 40 },
			["Chakrasan|shekzeer"] = { 2, 0, 29, 54 },
			["Heyblinkin|shekzeer"] = { 2, 0, 33, 59 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 11, 10, 52, 114 },
			["Ivonsa|garalon"] = { 11, 10, 63, 114 },
			["Kream|shekzeer"] = { 6, 14, -33, 36 },
			["Цианидвектор|flamegor"] = { 6, 14, -58, 31 },
			["Gavno|shekzeer"] = { 15, 2, 66, 81 },
			["ßonnießlue|shekzeer"] = { 15, 2, 66, 81 },
			["Talbyfirst|shekzeer"] = { 9, 5, 55, 40 },
			["Biggestegoeu|shekzeer"] = { 6, 7, -63, 88 },
			["Frannkytv|shekzeer"] = { 1, 8, -69, 121 },
			["Madapasaax|shekzeer"] = { 4, 5, -75, 106 },
			["Savexx|shekzeer"] = { 3, 6, -2, 106 },
			["Myk|shekzeer"] = { 1, 6, -34, 130 },
			["Abdiwallahi|shekzeer"] = { 5, 1, 37, 106 },
			["Deepfull|shekzeer"] = { 4, 2, 34, 133 },
			["Jaakùx|shekzeer"] = { 3, 3, 55, 15 },
			["Sixpackpeute|shekzeer"] = { 1, 4, 18, 129 },
			["Karnex|shekzeer"] = { 1, 3, -28, 106 },
			["Chakrasan|shekzeer"] = { 2, 0, 29, 54 },
			["Heyblinkin|shekzeer"] = { 2, 0, 33, 59 },
			["Jrabbit|shekzeer"] = { 0, 1, -2, 106 },
			["Warox|shekzeer"] = { 0, 1, 0, 115 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 11, 10, 52, 114 },
			["Ivonsa|garalon"] = { 11, 10, 63, 114 },
			["Kream|shekzeer"] = { 6, 14, -33, 36 },
			["Цианидвектор|flamegor"] = { 6, 14, -58, 31 },
			["Gavno|shekzeer"] = { 15, 2, 66, 81 },
			["ßonnießlue|shekzeer"] = { 15, 2, 66, 81 },
			["Talbyfirst|shekzeer"] = { 9, 5, 55, 40 },
			["Biggestegoeu|shekzeer"] = { 6, 7, -63, 88 },
			["Savexx|shekzeer"] = { 5, 8, 11, 106 },
			["Madapasaax|shekzeer"] = { 6, 5, -67, 106 },
			["Brazqrx|shekzeer"] = { 5, 5, 8, 225 },
			["Deepfull|shekzeer"] = { 5, 5, 12, 133 },
			["Taillung|shekzeer"] = { 5, 5, -68, 196 },
			["Frannkytv|shekzeer"] = { 1, 8, -69, 121 },
			["Myk|shekzeer"] = { 1, 6, -34, 130 },
			["Abdiwallahi|shekzeer"] = { 5, 1, 37, 106 },
			["Jaakùx|shekzeer"] = { 3, 3, 55, 15 },
			["Karnex|shekzeer"] = { 2, 4, -27, 106 },
			["Derxibro|shekzeer"] = { 2, 3, -23, 237 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 32, 282 },
			["Sixpackpeute|shekzeer"] = { 1, 4, 18, 129 },
			["Chakrasan|shekzeer"] = { 2, 0, 29, 54 },
			["Heyblinkin|shekzeer"] = { 2, 0, 33, 59 },
			["Smashbangz|shekzeer"] = { 0, 2, -12, 210 },
			["Commitment|shekzeer"] = { 0, 1, -7, 193 },
			["Jrabbit|shekzeer"] = { 0, 1, -2, 106 },
			["Warox|shekzeer"] = { 0, 1, 0, 115 },
			["Yhwatch|shekzeer"] = { 1, 0, 6, 221 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 11, 10, 52, 114 },
			["Ivonsa|garalon"] = { 11, 10, 63, 114 },
			["Kream|shekzeer"] = { 6, 14, -33, 36 },
			["Цианидвектор|flamegor"] = { 6, 14, -58, 31 },
			["Gavno|shekzeer"] = { 15, 2, 66, 81 },
			["ßonnießlue|shekzeer"] = { 15, 2, 66, 81 },
			["Talbyfirst|shekzeer"] = { 9, 5, 55, 40 },
			["Biggestegoeu|shekzeer"] = { 6, 7, -63, 88 },
			["Savexx|shekzeer"] = { 5, 8, 11, 106 },
			["Madapasaax|shekzeer"] = { 6, 5, -67, 106 },
			["Taillung|shekzeer"] = { 6, 5, -63, 196 },
			["Brazqrx|shekzeer"] = { 5, 5, 8, 225 },
			["Deepfull|shekzeer"] = { 5, 5, 12, 133 },
			["Frannkytv|shekzeer"] = { 1, 8, -69, 121 },
			["Myk|shekzeer"] = { 1, 6, -34, 130 },
			["Abdiwallahi|shekzeer"] = { 5, 1, 37, 106 },
			["Jaakùx|shekzeer"] = { 3, 3, 55, 15 },
			["Karnex|shekzeer"] = { 2, 4, -27, 106 },
			["Derxibro|shekzeer"] = { 2, 3, -23, 237 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 32, 282 },
			["Sixpackpeute|shekzeer"] = { 1, 4, 18, 129 },
			["Chakrasan|shekzeer"] = { 2, 0, 29, 54 },
			["Heyblinkin|shekzeer"] = { 2, 0, 33, 59 },
			["Smashbangz|shekzeer"] = { 0, 2, -12, 210 },
			["Commitment|shekzeer"] = { 0, 1, -7, 193 },
			["Jrabbit|shekzeer"] = { 0, 1, -2, 106 },
			["Keyoo|shekzeer"] = { 0, 1, -5, 382 },
			["Warox|shekzeer"] = { 0, 1, 0, 115 },
			["Yhwatch|shekzeer"] = { 1, 0, 6, 221 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 11, 10, 52, 114 },
			["Ivonsa|garalon"] = { 11, 10, 63, 114 },
			["Kream|shekzeer"] = { 6, 14, -33, 36 },
			["Цианидвектор|flamegor"] = { 6, 14, -58, 31 },
			["Gavno|shekzeer"] = { 15, 2, 66, 81 },
			["ßonnießlue|shekzeer"] = { 15, 2, 66, 81 },
			["Talbyfirst|shekzeer"] = { 9, 5, 55, 40 },
			["Biggestegoeu|shekzeer"] = { 6, 7, -63, 88 },
			["Savexx|shekzeer"] = { 5, 8, 11, 106 },
			["Madapasaax|shekzeer"] = { 6, 5, -67, 106 },
			["Taillung|shekzeer"] = { 6, 5, -63, 196 },
			["Brazqrx|shekzeer"] = { 5, 5, 8, 225 },
			["Deepfull|shekzeer"] = { 5, 5, 12, 133 },
			["Frannkytv|shekzeer"] = { 1, 8, -69, 121 },
			["Myk|shekzeer"] = { 1, 6, -34, 130 },
			["Abdiwallahi|shekzeer"] = { 5, 1, 37, 106 },
			["Jaakùx|shekzeer"] = { 3, 3, 55, 15 },
			["Karnex|shekzeer"] = { 2, 4, -27, 106 },
			["Nightstream|hoptallus"] = { 2, 4, 38, 1366 },
			["Derxibro|shekzeer"] = { 2, 3, -23, 237 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 32, 282 },
			["Sixpackpeute|shekzeer"] = { 1, 4, 18, 129 },
			["Zirkniaq|shekzeer"] = { 0, 3, -5, 1366 },
			["Chakrasan|shekzeer"] = { 2, 0, 29, 54 },
			["Heyblinkin|shekzeer"] = { 2, 0, 33, 59 },
			["Smashbangz|shekzeer"] = { 0, 2, -12, 210 },
			["Commitment|shekzeer"] = { 0, 1, -7, 193 },
			["Jrabbit|shekzeer"] = { 0, 1, -2, 106 },
			["Keyoo|shekzeer"] = { 0, 1, -5, 382 },
			["Mix|shekzeer"] = { 0, 1, 0, 1366 },
			["Warox|shekzeer"] = { 0, 1, 0, 115 },
			["Yhwatch|shekzeer"] = { 1, 0, 6, 221 },
		},
	},
}

