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
	built = 1798063224,
	builtText = "2026-12-23 05:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Taillung|shekzeer"] = { 4, 5, -71, 16 },
			["Brazqrx|shekzeer"] = { 4, 2, 31, 45 },
			["Derxibro|shekzeer"] = { 1, 3, -31, 57 },
			["Smashbangz|shekzeer"] = { 0, 2, -12, 30 },
			["Commitment|shekzeer"] = { 0, 1, -7, 13 },
			["Yhwatch|shekzeer"] = { 1, 0, 6, 41 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 5, 5, 8, 45 },
			["Taillung|shekzeer"] = { 5, 5, -68, 16 },
			["Derxibro|shekzeer"] = { 2, 3, -23, 57 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 32, 102 },
			["Deepfull|shekzeer"] = { 1, 3, -22, 106 },
			["Savexx|shekzeer"] = { 2, 2, 13, 106 },
			["Karnex|shekzeer"] = { 1, 1, 1, 106 },
			["Madapasaax|shekzeer"] = { 2, 0, 8, 106 },
			["Smashbangz|shekzeer"] = { 0, 2, -12, 30 },
			["Commitment|shekzeer"] = { 0, 1, -7, 13 },
			["Yhwatch|shekzeer"] = { 1, 0, 6, 41 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Taillung|shekzeer"] = { 6, 5, -63, 16 },
			["Brazqrx|shekzeer"] = { 5, 5, 8, 45 },
			["Derxibro|shekzeer"] = { 2, 3, -23, 57 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 32, 102 },
			["Deepfull|shekzeer"] = { 1, 3, -22, 106 },
			["Savexx|shekzeer"] = { 2, 2, 13, 106 },
			["Karnex|shekzeer"] = { 1, 1, 1, 106 },
			["Madapasaax|shekzeer"] = { 2, 0, 8, 106 },
			["Smashbangz|shekzeer"] = { 0, 2, -12, 30 },
			["Commitment|shekzeer"] = { 0, 1, -7, 13 },
			["Keyoo|shekzeer"] = { 0, 1, -5, 202 },
			["Yhwatch|shekzeer"] = { 1, 0, 6, 41 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Taillung|shekzeer"] = { 6, 5, -63, 16 },
			["Brazqrx|shekzeer"] = { 5, 5, 8, 45 },
			["Derxibro|shekzeer"] = { 2, 3, -23, 57 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 32, 102 },
			["Deepfull|shekzeer"] = { 1, 3, -22, 106 },
			["Savexx|shekzeer"] = { 2, 2, 13, 106 },
			["Karnex|shekzeer"] = { 1, 1, 1, 106 },
			["Madapasaax|shekzeer"] = { 2, 0, 8, 106 },
			["Smashbangz|shekzeer"] = { 0, 2, -12, 30 },
			["Commitment|shekzeer"] = { 0, 1, -7, 13 },
			["Keyoo|shekzeer"] = { 0, 1, -5, 202 },
			["Yhwatch|shekzeer"] = { 1, 0, 6, 41 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Цианидвектор|flamegor"] = { 12, 11, 9, 1301 },
			["Kream|shekzeer"] = { 12, 10, 38, 1303 },
			["Mix|shekzeer"] = { 7, 10, 118, 1186 },
			["Nightstream|hoptallus"] = { 7, 10, 82, 1186 },
			["Вялыйхантер|flamegor"] = { 4, 11, 2, 1288 },
			["Hayvanqt|shekzeer"] = { 6, 7, 87, 1400 },
			["Gavno|shekzeer"] = { 11, 1, 18, 1366 },
			["ßonnießlue|shekzeer"] = { 11, 1, 13, 1366 },
			["Taillung|shekzeer"] = { 6, 5, -63, 16 },
			["Brazqrx|shekzeer"] = { 5, 5, 8, 45 },
			["Cheruz|mirage-raceway"] = { 3, 5, 4, 1430 },
			["Eviltamer|mirage-raceway"] = { 3, 5, 10, 1366 },
			["Myk|shekzeer"] = { 5, 3, 26, 1422 },
			["Jaakùx|shekzeer"] = { 2, 5, 42, 1398 },
			["Derxibro|shekzeer"] = { 2, 3, -23, 57 },
			["Frannkytv|shekzeer"] = { 3, 2, 5, 1421 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 32, 102 },
			["Coldcofeesux|shekzeer"] = { 0, 4, -19, 1366 },
			["Deepfull|shekzeer"] = { 1, 3, -22, 106 },
			["Madapasaax|shekzeer"] = { 3, 1, -6, 106 },
			["Qopsz|shekzeer"] = { 1, 3, 19, 1350 },
			["Savexx|shekzeer"] = { 2, 2, 13, 106 },
			["Yrsk|shekzeer"] = { 1, 3, 19, 1347 },
			["Blèsséd|shekzeer"] = { 0, 3, -16, 1366 },
			["Makkezi|shekzeer"] = { 0, 3, -17, 1366 },
			["Zirkniaq|shekzeer"] = { 0, 3, -5, 1186 },
			["Dkv|garalon"] = { 0, 2, -11, 1431 },
			["Karnex|shekzeer"] = { 1, 1, 1, 106 },
			["Smashbangz|shekzeer"] = { 0, 2, -12, 30 },
			["Commitment|shekzeer"] = { 0, 1, -7, 13 },
			["Keyoo|shekzeer"] = { 0, 1, -5, 202 },
			["Yhwatch|shekzeer"] = { 1, 0, 6, 41 },
		},
	},
}

