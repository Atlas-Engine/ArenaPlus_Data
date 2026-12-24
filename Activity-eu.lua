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
	built = 1798081224,
	builtText = "2026-12-23 10:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Abdiwallahi|shekzeer"] = { 3, 2, 8, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 1, 6, -24, 156 },
			["Цианидвектор|flamegor"] = { 1, 6, -29, 151 },
			["Jaakùx|shekzeer"] = { 3, 3, 55, 135 },
			["Judithx|shekzeer"] = { 3, 3, -4, 136 },
			["Abdiwallahi|shekzeer"] = { 3, 2, 8, 46 },
			["Talbyfirst|shekzeer"] = { 3, 2, 11, 160 },
			["Chakrasan|shekzeer"] = { 2, 0, 29, 174 },
			["Heyblinkin|shekzeer"] = { 2, 0, 33, 179 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 11, 10, 52, 234 },
			["Ivonsa|garalon"] = { 11, 10, 63, 234 },
			["Kream|shekzeer"] = { 6, 14, -33, 156 },
			["Цианидвектор|flamegor"] = { 6, 14, -58, 151 },
			["Gavno|shekzeer"] = { 15, 2, 66, 201 },
			["ßonnießlue|shekzeer"] = { 15, 2, 66, 201 },
			["Talbyfirst|shekzeer"] = { 9, 5, 55, 160 },
			["Biggestegoeu|shekzeer"] = { 6, 7, -63, 208 },
			["Abdiwallahi|shekzeer"] = { 8, 3, 45, 46 },
			["Frannkytv|shekzeer"] = { 1, 8, -69, 241 },
			["Madapasaax|shekzeer"] = { 4, 5, -75, 226 },
			["Savexx|shekzeer"] = { 3, 6, -2, 226 },
			["Taillung|shekzeer"] = { 4, 5, -71, 316 },
			["Myk|shekzeer"] = { 1, 6, -34, 250 },
			["Brazqrx|shekzeer"] = { 4, 2, 31, 345 },
			["Deepfull|shekzeer"] = { 4, 2, 34, 253 },
			["Jaakùx|shekzeer"] = { 3, 3, 55, 135 },
			["Judithx|shekzeer"] = { 3, 3, -4, 136 },
			["Sixpackpeute|shekzeer"] = { 1, 4, 18, 249 },
			["Derxibro|shekzeer"] = { 1, 3, -31, 357 },
			["Karnex|shekzeer"] = { 1, 3, -28, 226 },
			["Chakrasan|shekzeer"] = { 2, 0, 29, 174 },
			["Heyblinkin|shekzeer"] = { 2, 0, 33, 179 },
			["Smashbangz|shekzeer"] = { 0, 2, -12, 330 },
			["Commitment|shekzeer"] = { 0, 1, -7, 313 },
			["Jrabbit|shekzeer"] = { 0, 1, -2, 226 },
			["Warox|shekzeer"] = { 0, 1, 0, 235 },
			["Yhwatch|shekzeer"] = { 1, 0, 6, 341 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 11, 10, 52, 234 },
			["Ivonsa|garalon"] = { 11, 10, 63, 234 },
			["Kream|shekzeer"] = { 6, 14, -33, 156 },
			["Цианидвектор|flamegor"] = { 6, 14, -58, 151 },
			["Gavno|shekzeer"] = { 15, 2, 66, 201 },
			["ßonnießlue|shekzeer"] = { 15, 2, 66, 201 },
			["Talbyfirst|shekzeer"] = { 9, 5, 55, 160 },
			["Biggestegoeu|shekzeer"] = { 6, 7, -63, 208 },
			["Savexx|shekzeer"] = { 5, 8, 11, 226 },
			["Abdiwallahi|shekzeer"] = { 8, 3, 45, 46 },
			["Madapasaax|shekzeer"] = { 6, 5, -67, 226 },
			["Taillung|shekzeer"] = { 6, 5, -63, 316 },
			["Brazqrx|shekzeer"] = { 5, 5, 8, 345 },
			["Deepfull|shekzeer"] = { 5, 5, 12, 253 },
			["Frannkytv|shekzeer"] = { 1, 8, -69, 241 },
			["Myk|shekzeer"] = { 1, 6, -34, 250 },
			["Jaakùx|shekzeer"] = { 3, 3, 55, 135 },
			["Judithx|shekzeer"] = { 3, 3, -4, 136 },
			["Karnex|shekzeer"] = { 2, 4, -27, 226 },
			["Derxibro|shekzeer"] = { 2, 3, -23, 357 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 32, 402 },
			["Sixpackpeute|shekzeer"] = { 1, 4, 18, 249 },
			["Chakrasan|shekzeer"] = { 2, 0, 29, 174 },
			["Heyblinkin|shekzeer"] = { 2, 0, 33, 179 },
			["Smashbangz|shekzeer"] = { 0, 2, -12, 330 },
			["Commitment|shekzeer"] = { 0, 1, -7, 313 },
			["Jrabbit|shekzeer"] = { 0, 1, -2, 226 },
			["Keyoo|shekzeer"] = { 0, 1, -5, 502 },
			["Warox|shekzeer"] = { 0, 1, 0, 235 },
			["Yhwatch|shekzeer"] = { 1, 0, 6, 341 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 11, 10, 52, 234 },
			["Ivonsa|garalon"] = { 11, 10, 63, 234 },
			["Kream|shekzeer"] = { 6, 14, -33, 156 },
			["Цианидвектор|flamegor"] = { 6, 14, -58, 151 },
			["Gavno|shekzeer"] = { 15, 2, 66, 201 },
			["ßonnießlue|shekzeer"] = { 15, 2, 66, 201 },
			["Talbyfirst|shekzeer"] = { 9, 5, 55, 160 },
			["Biggestegoeu|shekzeer"] = { 6, 7, -63, 208 },
			["Savexx|shekzeer"] = { 5, 8, 11, 226 },
			["Abdiwallahi|shekzeer"] = { 8, 3, 45, 46 },
			["Madapasaax|shekzeer"] = { 6, 5, -67, 226 },
			["Taillung|shekzeer"] = { 6, 5, -63, 316 },
			["Brazqrx|shekzeer"] = { 5, 5, 8, 345 },
			["Deepfull|shekzeer"] = { 5, 5, 12, 253 },
			["Frannkytv|shekzeer"] = { 1, 8, -69, 241 },
			["Myk|shekzeer"] = { 1, 6, -34, 250 },
			["Jaakùx|shekzeer"] = { 3, 3, 55, 135 },
			["Judithx|shekzeer"] = { 3, 3, -4, 136 },
			["Karnex|shekzeer"] = { 2, 4, -27, 226 },
			["Derxibro|shekzeer"] = { 2, 3, -23, 357 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 32, 402 },
			["Sixpackpeute|shekzeer"] = { 1, 4, 18, 249 },
			["Chakrasan|shekzeer"] = { 2, 0, 29, 174 },
			["Heyblinkin|shekzeer"] = { 2, 0, 33, 179 },
			["Smashbangz|shekzeer"] = { 0, 2, -12, 330 },
			["Commitment|shekzeer"] = { 0, 1, -7, 313 },
			["Jrabbit|shekzeer"] = { 0, 1, -2, 226 },
			["Keyoo|shekzeer"] = { 0, 1, -5, 502 },
			["Warox|shekzeer"] = { 0, 1, 0, 235 },
			["Yhwatch|shekzeer"] = { 1, 0, 6, 341 },
		},
	},
}

