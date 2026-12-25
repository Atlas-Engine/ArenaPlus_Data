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
	built = 1798156824,
	builtText = "2026-12-24 07:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Dorbluchees|shekzeer"] = { 1, 11, -31, 46 },
			["Biggestegoeu|shekzeer"] = { 2, 0, 2, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Dorbluchees|shekzeer"] = { 1, 11, -31, 46 },
			["Srtx|shekzeer"] = { 1, 11, -34, 106 },
			["Gavno|shekzeer"] = { 8, 0, 28, 103 },
			["ßonnießlue|shekzeer"] = { 8, 0, 28, 104 },
			["Brazqrx|shekzeer"] = { 3, 1, 22, 170 },
			["Алыйсокол|flamegor"] = { 3, 1, 18, 169 },
			["Biggestegoeu|shekzeer"] = { 2, 0, 2, 46 },
			["Вялыйхантер|flamegor"] = { 0, 2, 0, 71 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Dorbluchees|shekzeer"] = { 1, 11, -31, 46 },
			["Srtx|shekzeer"] = { 1, 11, -34, 106 },
			["Gavno|shekzeer"] = { 8, 0, 28, 103 },
			["ßonnießlue|shekzeer"] = { 8, 0, 28, 104 },
			["Brazqrx|shekzeer"] = { 3, 1, 22, 170 },
			["Алыйсокол|flamegor"] = { 3, 1, 18, 169 },
			["Biggestegoeu|shekzeer"] = { 2, 0, 2, 46 },
			["Вялыйхантер|flamegor"] = { 0, 2, 0, 71 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dorbluchees|shekzeer"] = { 1, 11, -31, 46 },
			["Srtx|shekzeer"] = { 1, 11, -34, 106 },
			["Gavno|shekzeer"] = { 8, 0, 28, 103 },
			["ßonnießlue|shekzeer"] = { 8, 0, 28, 104 },
			["Azn|shekzeer"] = { 1, 3, 20, 628 },
			["Brazqrx|shekzeer"] = { 3, 1, 22, 170 },
			["Tail|razorfen"] = { 1, 3, 20, 624 },
			["Алыйсокол|flamegor"] = { 3, 1, 18, 169 },
			["Dmforboost|garalon"] = { 2, 1, 41, 628 },
			["Shoe|shekzeer"] = { 2, 1, 41, 628 },
			["Biggestegoeu|shekzeer"] = { 2, 0, 2, 46 },
			["Вялыйхантер|flamegor"] = { 0, 2, 0, 71 },
			["Hapless|everlook"] = { 1, 0, 4, 619 },
			["Вполпинка|flamegor"] = { 1, 0, 4, 619 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Azn|shekzeer"] = { 6, 8, 127, 628 },
			["Tail|razorfen"] = { 6, 8, 127, 624 },
			["Dmforboost|garalon"] = { 6, 6, 127, 628 },
			["Dorbluchees|shekzeer"] = { 1, 11, -31, 46 },
			["Shoe|shekzeer"] = { 6, 6, 127, 628 },
			["Srtx|shekzeer"] = { 1, 11, -34, 106 },
			["Gavno|shekzeer"] = { 8, 0, 28, 103 },
			["ßonnießlue|shekzeer"] = { 8, 0, 28, 104 },
			["Kream|shekzeer"] = { 1, 6, -24, 1416 },
			["Цианидвектор|flamegor"] = { 1, 6, -29, 1411 },
			["Jaakùx|shekzeer"] = { 3, 3, 55, 1395 },
			["Judithx|shekzeer"] = { 3, 3, -4, 1396 },
			["Abdiwallahi|shekzeer"] = { 3, 2, 8, 1306 },
			["Talbyfirst|shekzeer"] = { 3, 2, 11, 1420 },
			["Brazqrx|shekzeer"] = { 3, 1, 22, 170 },
			["Алыйсокол|flamegor"] = { 3, 1, 18, 169 },
			["Biggestegoeu|shekzeer"] = { 2, 0, 2, 46 },
			["Chakrasan|shekzeer"] = { 2, 0, 29, 1434 },
			["Heyblinkin|shekzeer"] = { 2, 0, 33, 1439 },
			["Вялыйхантер|flamegor"] = { 0, 2, 0, 71 },
			["Hapless|everlook"] = { 1, 0, 4, 619 },
			["Вполпинка|flamegor"] = { 1, 0, 4, 619 },
		},
	},
}

