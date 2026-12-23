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
	built = 1798066828,
	builtText = "2026-12-23 06:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 5, 7, 27, 51 },
			["Myk|shekzeer"] = { 1, 6, -34, 10 },
			["Deepfull|shekzeer"] = { 4, 2, 34, 13 },
			["Sixpackpeute|shekzeer"] = { 1, 4, 18, 9 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 5, 7, 27, 51 },
			["Brazqrx|shekzeer"] = { 5, 5, 8, 105 },
			["Deepfull|shekzeer"] = { 5, 5, 12, 13 },
			["Taillung|shekzeer"] = { 4, 5, -71, 76 },
			["Myk|shekzeer"] = { 1, 6, -34, 10 },
			["Derxibro|shekzeer"] = { 2, 3, -23, 117 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 32, 162 },
			["Sixpackpeute|shekzeer"] = { 1, 4, 18, 9 },
			["Savexx|shekzeer"] = { 2, 1, 18, 166 },
			["Karnex|shekzeer"] = { 1, 1, 1, 166 },
			["Madapasaax|shekzeer"] = { 2, 0, 8, 166 },
			["Smashbangz|shekzeer"] = { 0, 2, -12, 90 },
			["Commitment|shekzeer"] = { 0, 1, -7, 73 },
			["Yhwatch|shekzeer"] = { 1, 0, 6, 101 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 5, 7, 27, 51 },
			["Taillung|shekzeer"] = { 6, 5, -63, 76 },
			["Brazqrx|shekzeer"] = { 5, 5, 8, 105 },
			["Deepfull|shekzeer"] = { 5, 5, 12, 13 },
			["Myk|shekzeer"] = { 1, 6, -34, 10 },
			["Derxibro|shekzeer"] = { 2, 3, -23, 117 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 32, 162 },
			["Sixpackpeute|shekzeer"] = { 1, 4, 18, 9 },
			["Savexx|shekzeer"] = { 2, 2, 13, 166 },
			["Karnex|shekzeer"] = { 1, 1, 1, 166 },
			["Madapasaax|shekzeer"] = { 2, 0, 8, 166 },
			["Smashbangz|shekzeer"] = { 0, 2, -12, 90 },
			["Commitment|shekzeer"] = { 0, 1, -7, 73 },
			["Keyoo|shekzeer"] = { 0, 1, -5, 262 },
			["Yhwatch|shekzeer"] = { 1, 0, 6, 101 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 5, 7, 27, 51 },
			["Taillung|shekzeer"] = { 6, 5, -63, 76 },
			["Brazqrx|shekzeer"] = { 5, 5, 8, 105 },
			["Deepfull|shekzeer"] = { 5, 5, 12, 13 },
			["Myk|shekzeer"] = { 1, 6, -34, 10 },
			["Derxibro|shekzeer"] = { 2, 3, -23, 117 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 32, 162 },
			["Sixpackpeute|shekzeer"] = { 1, 4, 18, 9 },
			["Savexx|shekzeer"] = { 2, 2, 13, 166 },
			["Karnex|shekzeer"] = { 1, 1, 1, 166 },
			["Madapasaax|shekzeer"] = { 2, 0, 8, 166 },
			["Smashbangz|shekzeer"] = { 0, 2, -12, 90 },
			["Commitment|shekzeer"] = { 0, 1, -7, 73 },
			["Keyoo|shekzeer"] = { 0, 1, -5, 262 },
			["Yhwatch|shekzeer"] = { 1, 0, 6, 101 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Цианидвектор|flamegor"] = { 12, 11, 9, 1361 },
			["Kream|shekzeer"] = { 12, 8, 48, 1363 },
			["Mix|shekzeer"] = { 7, 10, 118, 1246 },
			["Nightstream|hoptallus"] = { 7, 10, 82, 1246 },
			["Вялыйхантер|flamegor"] = { 4, 11, 2, 1348 },
			["Gavno|shekzeer"] = { 11, 1, 18, 1426 },
			["Ivonsa|garalon"] = { 5, 7, 27, 51 },
			["ßonnießlue|shekzeer"] = { 11, 1, 13, 1426 },
			["Taillung|shekzeer"] = { 6, 5, -63, 76 },
			["Brazqrx|shekzeer"] = { 5, 5, 8, 105 },
			["Deepfull|shekzeer"] = { 5, 5, 12, 13 },
			["Eviltamer|mirage-raceway"] = { 3, 5, 10, 1426 },
			["Myk|shekzeer"] = { 1, 6, -34, 10 },
			["Derxibro|shekzeer"] = { 2, 3, -23, 117 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 32, 162 },
			["Sixpackpeute|shekzeer"] = { 1, 4, 18, 9 },
			["Coldcofeesux|shekzeer"] = { 0, 4, -19, 1426 },
			["Madapasaax|shekzeer"] = { 3, 1, -6, 166 },
			["Qopsz|shekzeer"] = { 1, 3, 19, 1410 },
			["Savexx|shekzeer"] = { 2, 2, 13, 166 },
			["Yrsk|shekzeer"] = { 1, 3, 19, 1407 },
			["Blèsséd|shekzeer"] = { 0, 3, -16, 1426 },
			["Makkezi|shekzeer"] = { 0, 3, -17, 1426 },
			["Zirkniaq|shekzeer"] = { 0, 3, -5, 1246 },
			["Karnex|shekzeer"] = { 1, 1, 1, 166 },
			["Smashbangz|shekzeer"] = { 0, 2, -12, 90 },
			["Commitment|shekzeer"] = { 0, 1, -7, 73 },
			["Keyoo|shekzeer"] = { 0, 1, -5, 262 },
			["Yhwatch|shekzeer"] = { 1, 0, 6, 101 },
		},
	},
}

