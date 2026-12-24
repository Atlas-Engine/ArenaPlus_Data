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
	built = 1798149622,
	builtText = "2026-12-24 05:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 3, 1, 22, 50 },
			["Алыйсокол|flamegor"] = { 3, 1, 18, 49 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 3, 1, 22, 50 },
			["Алыйсокол|flamegor"] = { 3, 1, 18, 49 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 3, 1, 22, 50 },
			["Алыйсокол|flamegor"] = { 3, 1, 18, 49 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Azn|shekzeer"] = { 6, 7, 127, 508 },
			["Tail|razorfen"] = { 6, 7, 127, 504 },
			["Dmforboost|garalon"] = { 6, 6, 127, 508 },
			["Shoe|shekzeer"] = { 6, 6, 127, 508 },
			["Brazqrx|shekzeer"] = { 3, 1, 22, 50 },
			["Алыйсокол|flamegor"] = { 3, 1, 18, 49 },
			["Hapless|everlook"] = { 1, 0, 4, 499 },
			["Вполпинка|flamegor"] = { 1, 0, 4, 499 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 11, 10, 52, 1374 },
			["Ivonsa|garalon"] = { 11, 10, 63, 1374 },
			["Kream|shekzeer"] = { 6, 14, -33, 1296 },
			["Цианидвектор|flamegor"] = { 6, 14, -58, 1291 },
			["Gavno|shekzeer"] = { 15, 2, 66, 1341 },
			["ßonnießlue|shekzeer"] = { 15, 2, 66, 1341 },
			["Azn|shekzeer"] = { 6, 8, 127, 508 },
			["Tail|razorfen"] = { 6, 8, 127, 504 },
			["Talbyfirst|shekzeer"] = { 9, 5, 55, 1300 },
			["Biggestegoeu|shekzeer"] = { 6, 7, -63, 1348 },
			["Dmforboost|garalon"] = { 6, 6, 127, 508 },
			["Shoe|shekzeer"] = { 6, 6, 127, 508 },
			["Abdiwallahi|shekzeer"] = { 8, 3, 45, 1186 },
			["Frannkytv|shekzeer"] = { 1, 8, -69, 1381 },
			["Madapasaax|shekzeer"] = { 4, 5, -75, 1366 },
			["Savexx|shekzeer"] = { 3, 6, -2, 1366 },
			["Myk|shekzeer"] = { 1, 6, -34, 1390 },
			["Jaakùx|shekzeer"] = { 3, 3, 55, 1275 },
			["Judithx|shekzeer"] = { 3, 3, -4, 1276 },
			["Sixpackpeute|shekzeer"] = { 1, 4, 18, 1389 },
			["Brazqrx|shekzeer"] = { 3, 1, 22, 50 },
			["Karnex|shekzeer"] = { 1, 3, -28, 1366 },
			["Алыйсокол|flamegor"] = { 3, 1, 18, 49 },
			["Chakrasan|shekzeer"] = { 2, 0, 29, 1314 },
			["Heyblinkin|shekzeer"] = { 2, 0, 33, 1319 },
			["Hapless|everlook"] = { 1, 0, 4, 499 },
			["Jrabbit|shekzeer"] = { 0, 1, -2, 1366 },
			["Warox|shekzeer"] = { 0, 1, 0, 1375 },
			["Вполпинка|flamegor"] = { 1, 0, 4, 499 },
		},
	},
}

