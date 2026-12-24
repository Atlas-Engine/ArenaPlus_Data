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
	built = 1798146025,
	builtText = "2026-12-24 04:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Azn|shekzeer"] = { 6, 7, 127, 448 },
			["Tail|razorfen"] = { 6, 7, 127, 444 },
			["Dmforboost|garalon"] = { 6, 6, 127, 448 },
			["Shoe|shekzeer"] = { 6, 6, 127, 448 },
			["Hapless|everlook"] = { 1, 0, 4, 439 },
			["Вполпинка|flamegor"] = { 1, 0, 4, 439 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 11, 10, 52, 1314 },
			["Ivonsa|garalon"] = { 11, 10, 63, 1314 },
			["Kream|shekzeer"] = { 6, 14, -33, 1236 },
			["Цианидвектор|flamegor"] = { 6, 14, -58, 1231 },
			["Gavno|shekzeer"] = { 15, 2, 66, 1281 },
			["ßonnießlue|shekzeer"] = { 15, 2, 66, 1281 },
			["Azn|shekzeer"] = { 6, 8, 127, 448 },
			["Tail|razorfen"] = { 6, 8, 127, 444 },
			["Talbyfirst|shekzeer"] = { 9, 5, 55, 1240 },
			["Biggestegoeu|shekzeer"] = { 6, 7, -63, 1288 },
			["Dmforboost|garalon"] = { 6, 6, 127, 448 },
			["Shoe|shekzeer"] = { 6, 6, 127, 448 },
			["Abdiwallahi|shekzeer"] = { 8, 3, 45, 1126 },
			["Frannkytv|shekzeer"] = { 1, 8, -69, 1321 },
			["Madapasaax|shekzeer"] = { 4, 5, -75, 1306 },
			["Savexx|shekzeer"] = { 3, 6, -2, 1306 },
			["Taillung|shekzeer"] = { 4, 5, -71, 1396 },
			["Myk|shekzeer"] = { 1, 6, -34, 1330 },
			["Brazqrx|shekzeer"] = { 4, 2, 31, 1425 },
			["Jaakùx|shekzeer"] = { 3, 3, 55, 1215 },
			["Judithx|shekzeer"] = { 3, 3, -4, 1216 },
			["Sixpackpeute|shekzeer"] = { 1, 4, 18, 1329 },
			["Derxibro|shekzeer"] = { 1, 3, -31, 1437 },
			["Karnex|shekzeer"] = { 1, 3, -28, 1306 },
			["Chakrasan|shekzeer"] = { 2, 0, 29, 1254 },
			["Heyblinkin|shekzeer"] = { 2, 0, 33, 1259 },
			["Smashbangz|shekzeer"] = { 0, 2, -12, 1410 },
			["Commitment|shekzeer"] = { 0, 1, -7, 1393 },
			["Hapless|everlook"] = { 1, 0, 4, 439 },
			["Jrabbit|shekzeer"] = { 0, 1, -2, 1306 },
			["Warox|shekzeer"] = { 0, 1, 0, 1315 },
			["Yhwatch|shekzeer"] = { 1, 0, 6, 1421 },
			["Вполпинка|flamegor"] = { 1, 0, 4, 439 },
		},
	},
}

