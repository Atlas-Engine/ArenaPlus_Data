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
	built = 1798153223,
	builtText = "2026-12-24 06:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Srtx|shekzeer"] = { 1, 11, -34, 46 },
			["Gavno|shekzeer"] = { 8, 0, 28, 43 },
			["ßonnießlue|shekzeer"] = { 8, 0, 28, 44 },
			["Вялыйхантер|flamegor"] = { 0, 2, 0, 11 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Srtx|shekzeer"] = { 1, 11, -34, 46 },
			["Gavno|shekzeer"] = { 8, 0, 28, 43 },
			["ßonnießlue|shekzeer"] = { 8, 0, 28, 44 },
			["Brazqrx|shekzeer"] = { 3, 1, 22, 110 },
			["Алыйсокол|flamegor"] = { 3, 1, 18, 109 },
			["Вялыйхантер|flamegor"] = { 0, 2, 0, 11 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Srtx|shekzeer"] = { 1, 11, -34, 46 },
			["Gavno|shekzeer"] = { 8, 0, 28, 43 },
			["ßonnießlue|shekzeer"] = { 8, 0, 28, 44 },
			["Brazqrx|shekzeer"] = { 3, 1, 22, 110 },
			["Алыйсокол|flamegor"] = { 3, 1, 18, 109 },
			["Вялыйхантер|flamegor"] = { 0, 2, 0, 11 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Srtx|shekzeer"] = { 1, 11, -34, 46 },
			["Gavno|shekzeer"] = { 8, 0, 28, 43 },
			["ßonnießlue|shekzeer"] = { 8, 0, 28, 44 },
			["Azn|shekzeer"] = { 1, 3, 20, 568 },
			["Brazqrx|shekzeer"] = { 3, 1, 22, 110 },
			["Tail|razorfen"] = { 1, 3, 20, 564 },
			["Алыйсокол|flamegor"] = { 3, 1, 18, 109 },
			["Dmforboost|garalon"] = { 2, 1, 41, 568 },
			["Shoe|shekzeer"] = { 2, 1, 41, 568 },
			["Вялыйхантер|flamegor"] = { 0, 2, 0, 11 },
			["Hapless|everlook"] = { 1, 0, 4, 559 },
			["Вполпинка|flamegor"] = { 1, 0, 4, 559 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gavno|shekzeer"] = { 23, 2, 94, 43 },
			["ßonnießlue|shekzeer"] = { 23, 2, 94, 44 },
			["Bozzclqwnx|shekzeer"] = { 11, 10, 52, 1434 },
			["Kream|shekzeer"] = { 6, 14, -33, 1356 },
			["Цианидвектор|flamegor"] = { 6, 14, -58, 1351 },
			["Azn|shekzeer"] = { 6, 8, 127, 568 },
			["Tail|razorfen"] = { 6, 8, 127, 564 },
			["Talbyfirst|shekzeer"] = { 9, 5, 55, 1360 },
			["Biggestegoeu|shekzeer"] = { 6, 7, -63, 1408 },
			["Dmforboost|garalon"] = { 6, 6, 127, 568 },
			["Shoe|shekzeer"] = { 6, 6, 127, 568 },
			["Srtx|shekzeer"] = { 1, 11, -34, 46 },
			["Abdiwallahi|shekzeer"] = { 8, 3, 45, 1246 },
			["Ivonsa|garalon"] = { 6, 3, 36, 1434 },
			["Madapasaax|shekzeer"] = { 4, 5, -75, 1426 },
			["Savexx|shekzeer"] = { 3, 6, -2, 1426 },
			["Jaakùx|shekzeer"] = { 3, 3, 55, 1335 },
			["Judithx|shekzeer"] = { 3, 3, -4, 1336 },
			["Brazqrx|shekzeer"] = { 3, 1, 22, 110 },
			["Karnex|shekzeer"] = { 1, 3, -28, 1426 },
			["Алыйсокол|flamegor"] = { 3, 1, 18, 109 },
			["Chakrasan|shekzeer"] = { 2, 0, 29, 1374 },
			["Heyblinkin|shekzeer"] = { 2, 0, 33, 1379 },
			["Вялыйхантер|flamegor"] = { 0, 2, 0, 11 },
			["Hapless|everlook"] = { 1, 0, 4, 559 },
			["Jrabbit|shekzeer"] = { 0, 1, -2, 1426 },
			["Warox|shekzeer"] = { 0, 1, 0, 1435 },
			["Вполпинка|flamegor"] = { 1, 0, 4, 559 },
		},
	},
}

