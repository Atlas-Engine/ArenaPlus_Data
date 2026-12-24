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
	built = 1798084824,
	builtText = "2026-12-23 11:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Abdiwallahi|shekzeer"] = { 3, 2, 8, 106 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 11, 10, 52, 294 },
			["Ivonsa|garalon"] = { 11, 10, 63, 294 },
			["Kream|shekzeer"] = { 6, 14, -33, 216 },
			["Цианидвектор|flamegor"] = { 6, 14, -58, 211 },
			["Gavno|shekzeer"] = { 15, 2, 66, 261 },
			["ßonnießlue|shekzeer"] = { 15, 2, 66, 261 },
			["Talbyfirst|shekzeer"] = { 9, 5, 55, 220 },
			["Biggestegoeu|shekzeer"] = { 6, 7, -63, 268 },
			["Abdiwallahi|shekzeer"] = { 8, 3, 45, 106 },
			["Frannkytv|shekzeer"] = { 1, 8, -69, 301 },
			["Madapasaax|shekzeer"] = { 4, 5, -75, 286 },
			["Savexx|shekzeer"] = { 3, 6, -2, 286 },
			["Myk|shekzeer"] = { 1, 6, -34, 310 },
			["Deepfull|shekzeer"] = { 4, 2, 34, 313 },
			["Jaakùx|shekzeer"] = { 3, 3, 55, 195 },
			["Judithx|shekzeer"] = { 3, 3, -4, 196 },
			["Sixpackpeute|shekzeer"] = { 1, 4, 18, 309 },
			["Karnex|shekzeer"] = { 1, 3, -28, 286 },
			["Chakrasan|shekzeer"] = { 2, 0, 29, 234 },
			["Heyblinkin|shekzeer"] = { 2, 0, 33, 239 },
			["Jrabbit|shekzeer"] = { 0, 1, -2, 286 },
			["Warox|shekzeer"] = { 0, 1, 0, 295 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 11, 10, 52, 294 },
			["Ivonsa|garalon"] = { 11, 10, 63, 294 },
			["Kream|shekzeer"] = { 6, 14, -33, 216 },
			["Цианидвектор|flamegor"] = { 6, 14, -58, 211 },
			["Gavno|shekzeer"] = { 15, 2, 66, 261 },
			["ßonnießlue|shekzeer"] = { 15, 2, 66, 261 },
			["Talbyfirst|shekzeer"] = { 9, 5, 55, 220 },
			["Biggestegoeu|shekzeer"] = { 6, 7, -63, 268 },
			["Savexx|shekzeer"] = { 5, 8, 11, 286 },
			["Abdiwallahi|shekzeer"] = { 8, 3, 45, 106 },
			["Madapasaax|shekzeer"] = { 6, 5, -67, 286 },
			["Taillung|shekzeer"] = { 6, 5, -63, 376 },
			["Brazqrx|shekzeer"] = { 5, 5, 8, 405 },
			["Deepfull|shekzeer"] = { 5, 5, 12, 313 },
			["Frannkytv|shekzeer"] = { 1, 8, -69, 301 },
			["Myk|shekzeer"] = { 1, 6, -34, 310 },
			["Jaakùx|shekzeer"] = { 3, 3, 55, 195 },
			["Judithx|shekzeer"] = { 3, 3, -4, 196 },
			["Karnex|shekzeer"] = { 2, 4, -27, 286 },
			["Derxibro|shekzeer"] = { 2, 3, -23, 417 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 32, 462 },
			["Sixpackpeute|shekzeer"] = { 1, 4, 18, 309 },
			["Chakrasan|shekzeer"] = { 2, 0, 29, 234 },
			["Heyblinkin|shekzeer"] = { 2, 0, 33, 239 },
			["Smashbangz|shekzeer"] = { 0, 2, -12, 390 },
			["Commitment|shekzeer"] = { 0, 1, -7, 373 },
			["Jrabbit|shekzeer"] = { 0, 1, -2, 286 },
			["Keyoo|shekzeer"] = { 0, 1, -5, 562 },
			["Warox|shekzeer"] = { 0, 1, 0, 295 },
			["Yhwatch|shekzeer"] = { 1, 0, 6, 401 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 11, 10, 52, 294 },
			["Ivonsa|garalon"] = { 11, 10, 63, 294 },
			["Kream|shekzeer"] = { 6, 14, -33, 216 },
			["Цианидвектор|flamegor"] = { 6, 14, -58, 211 },
			["Gavno|shekzeer"] = { 15, 2, 66, 261 },
			["ßonnießlue|shekzeer"] = { 15, 2, 66, 261 },
			["Talbyfirst|shekzeer"] = { 9, 5, 55, 220 },
			["Biggestegoeu|shekzeer"] = { 6, 7, -63, 268 },
			["Savexx|shekzeer"] = { 5, 8, 11, 286 },
			["Abdiwallahi|shekzeer"] = { 8, 3, 45, 106 },
			["Madapasaax|shekzeer"] = { 6, 5, -67, 286 },
			["Taillung|shekzeer"] = { 6, 5, -63, 376 },
			["Brazqrx|shekzeer"] = { 5, 5, 8, 405 },
			["Deepfull|shekzeer"] = { 5, 5, 12, 313 },
			["Frannkytv|shekzeer"] = { 1, 8, -69, 301 },
			["Myk|shekzeer"] = { 1, 6, -34, 310 },
			["Jaakùx|shekzeer"] = { 3, 3, 55, 195 },
			["Judithx|shekzeer"] = { 3, 3, -4, 196 },
			["Karnex|shekzeer"] = { 2, 4, -27, 286 },
			["Derxibro|shekzeer"] = { 2, 3, -23, 417 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 32, 462 },
			["Sixpackpeute|shekzeer"] = { 1, 4, 18, 309 },
			["Chakrasan|shekzeer"] = { 2, 0, 29, 234 },
			["Heyblinkin|shekzeer"] = { 2, 0, 33, 239 },
			["Smashbangz|shekzeer"] = { 0, 2, -12, 390 },
			["Commitment|shekzeer"] = { 0, 1, -7, 373 },
			["Jrabbit|shekzeer"] = { 0, 1, -2, 286 },
			["Keyoo|shekzeer"] = { 0, 1, -5, 562 },
			["Warox|shekzeer"] = { 0, 1, 0, 295 },
			["Yhwatch|shekzeer"] = { 1, 0, 6, 401 },
		},
	},
}

