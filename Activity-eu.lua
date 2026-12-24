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
	built = 1798077633,
	builtText = "2026-12-23 09:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 11, 10, 52, 174 },
			["Kream|shekzeer"] = { 6, 14, -33, 96 },
			["Цианидвектор|flamegor"] = { 6, 14, -58, 91 },
			["Gavno|shekzeer"] = { 15, 2, 66, 141 },
			["ßonnießlue|shekzeer"] = { 15, 2, 66, 141 },
			["Talbyfirst|shekzeer"] = { 9, 5, 55, 100 },
			["Biggestegoeu|shekzeer"] = { 6, 7, -63, 148 },
			["Ivonsa|garalon"] = { 6, 3, 36, 174 },
			["Madapasaax|shekzeer"] = { 4, 5, -75, 167 },
			["Savexx|shekzeer"] = { 3, 6, -2, 167 },
			["Abdiwallahi|shekzeer"] = { 5, 1, 37, 167 },
			["Jaakùx|shekzeer"] = { 3, 3, 55, 75 },
			["Judithx|shekzeer"] = { 3, 3, -4, 76 },
			["Karnex|shekzeer"] = { 1, 3, -28, 167 },
			["Chakrasan|shekzeer"] = { 2, 0, 29, 114 },
			["Heyblinkin|shekzeer"] = { 2, 0, 33, 119 },
			["Jrabbit|shekzeer"] = { 0, 1, -2, 167 },
			["Warox|shekzeer"] = { 0, 1, 0, 175 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 11, 10, 52, 174 },
			["Ivonsa|garalon"] = { 11, 10, 63, 174 },
			["Kream|shekzeer"] = { 6, 14, -33, 96 },
			["Цианидвектор|flamegor"] = { 6, 14, -58, 91 },
			["Gavno|shekzeer"] = { 15, 2, 66, 141 },
			["ßonnießlue|shekzeer"] = { 15, 2, 66, 141 },
			["Talbyfirst|shekzeer"] = { 9, 5, 55, 100 },
			["Biggestegoeu|shekzeer"] = { 6, 7, -63, 148 },
			["Savexx|shekzeer"] = { 5, 7, 16, 167 },
			["Madapasaax|shekzeer"] = { 6, 5, -67, 167 },
			["Brazqrx|shekzeer"] = { 5, 5, 8, 285 },
			["Deepfull|shekzeer"] = { 5, 5, 12, 194 },
			["Frannkytv|shekzeer"] = { 1, 8, -69, 182 },
			["Taillung|shekzeer"] = { 4, 5, -71, 256 },
			["Myk|shekzeer"] = { 1, 6, -34, 190 },
			["Abdiwallahi|shekzeer"] = { 5, 1, 37, 167 },
			["Jaakùx|shekzeer"] = { 3, 3, 55, 75 },
			["Judithx|shekzeer"] = { 3, 3, -4, 76 },
			["Karnex|shekzeer"] = { 2, 4, -27, 167 },
			["Derxibro|shekzeer"] = { 2, 3, -23, 297 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 32, 342 },
			["Sixpackpeute|shekzeer"] = { 1, 4, 18, 189 },
			["Chakrasan|shekzeer"] = { 2, 0, 29, 114 },
			["Heyblinkin|shekzeer"] = { 2, 0, 33, 119 },
			["Smashbangz|shekzeer"] = { 0, 2, -12, 270 },
			["Commitment|shekzeer"] = { 0, 1, -7, 253 },
			["Jrabbit|shekzeer"] = { 0, 1, -2, 167 },
			["Warox|shekzeer"] = { 0, 1, 0, 175 },
			["Yhwatch|shekzeer"] = { 1, 0, 6, 281 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 11, 10, 52, 174 },
			["Ivonsa|garalon"] = { 11, 10, 63, 174 },
			["Kream|shekzeer"] = { 6, 14, -33, 96 },
			["Цианидвектор|flamegor"] = { 6, 14, -58, 91 },
			["Gavno|shekzeer"] = { 15, 2, 66, 141 },
			["ßonnießlue|shekzeer"] = { 15, 2, 66, 141 },
			["Talbyfirst|shekzeer"] = { 9, 5, 55, 100 },
			["Biggestegoeu|shekzeer"] = { 6, 7, -63, 148 },
			["Savexx|shekzeer"] = { 5, 8, 11, 167 },
			["Madapasaax|shekzeer"] = { 6, 5, -67, 167 },
			["Taillung|shekzeer"] = { 6, 5, -63, 256 },
			["Brazqrx|shekzeer"] = { 5, 5, 8, 285 },
			["Deepfull|shekzeer"] = { 5, 5, 12, 194 },
			["Frannkytv|shekzeer"] = { 1, 8, -69, 182 },
			["Myk|shekzeer"] = { 1, 6, -34, 190 },
			["Abdiwallahi|shekzeer"] = { 5, 1, 37, 167 },
			["Jaakùx|shekzeer"] = { 3, 3, 55, 75 },
			["Judithx|shekzeer"] = { 3, 3, -4, 76 },
			["Karnex|shekzeer"] = { 2, 4, -27, 167 },
			["Derxibro|shekzeer"] = { 2, 3, -23, 297 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 32, 342 },
			["Sixpackpeute|shekzeer"] = { 1, 4, 18, 189 },
			["Chakrasan|shekzeer"] = { 2, 0, 29, 114 },
			["Heyblinkin|shekzeer"] = { 2, 0, 33, 119 },
			["Smashbangz|shekzeer"] = { 0, 2, -12, 270 },
			["Commitment|shekzeer"] = { 0, 1, -7, 253 },
			["Jrabbit|shekzeer"] = { 0, 1, -2, 167 },
			["Keyoo|shekzeer"] = { 0, 1, -5, 442 },
			["Warox|shekzeer"] = { 0, 1, 0, 175 },
			["Yhwatch|shekzeer"] = { 1, 0, 6, 281 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 11, 10, 52, 174 },
			["Ivonsa|garalon"] = { 11, 10, 63, 174 },
			["Kream|shekzeer"] = { 6, 14, -33, 96 },
			["Цианидвектор|flamegor"] = { 6, 14, -58, 91 },
			["Gavno|shekzeer"] = { 15, 2, 66, 141 },
			["ßonnießlue|shekzeer"] = { 15, 2, 66, 141 },
			["Talbyfirst|shekzeer"] = { 9, 5, 55, 100 },
			["Biggestegoeu|shekzeer"] = { 6, 7, -63, 148 },
			["Savexx|shekzeer"] = { 5, 8, 11, 167 },
			["Madapasaax|shekzeer"] = { 6, 5, -67, 167 },
			["Taillung|shekzeer"] = { 6, 5, -63, 256 },
			["Brazqrx|shekzeer"] = { 5, 5, 8, 285 },
			["Deepfull|shekzeer"] = { 5, 5, 12, 194 },
			["Frannkytv|shekzeer"] = { 1, 8, -69, 182 },
			["Myk|shekzeer"] = { 1, 6, -34, 190 },
			["Abdiwallahi|shekzeer"] = { 5, 1, 37, 167 },
			["Jaakùx|shekzeer"] = { 3, 3, 55, 75 },
			["Judithx|shekzeer"] = { 3, 3, -4, 76 },
			["Karnex|shekzeer"] = { 2, 4, -27, 167 },
			["Nightstream|hoptallus"] = { 2, 4, 38, 1427 },
			["Derxibro|shekzeer"] = { 2, 3, -23, 297 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 32, 342 },
			["Sixpackpeute|shekzeer"] = { 1, 4, 18, 189 },
			["Zirkniaq|shekzeer"] = { 0, 3, -5, 1427 },
			["Chakrasan|shekzeer"] = { 2, 0, 29, 114 },
			["Heyblinkin|shekzeer"] = { 2, 0, 33, 119 },
			["Smashbangz|shekzeer"] = { 0, 2, -12, 270 },
			["Commitment|shekzeer"] = { 0, 1, -7, 253 },
			["Jrabbit|shekzeer"] = { 0, 1, -2, 167 },
			["Keyoo|shekzeer"] = { 0, 1, -5, 442 },
			["Mix|shekzeer"] = { 0, 1, 0, 1427 },
			["Warox|shekzeer"] = { 0, 1, 0, 175 },
			["Yhwatch|shekzeer"] = { 1, 0, 6, 281 },
		},
	},
}

