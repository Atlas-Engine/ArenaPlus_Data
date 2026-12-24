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
	built = 1798138823,
	builtText = "2026-12-24 02:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Azn|shekzeer"] = { 1, 3, 20, 328 },
			["Tail|razorfen"] = { 1, 3, 20, 324 },
			["Dmforboost|garalon"] = { 2, 1, 41, 328 },
			["Shoe|shekzeer"] = { 2, 1, 41, 328 },
			["Hapless|everlook"] = { 1, 0, 4, 319 },
			["Вполпинка|flamegor"] = { 1, 0, 4, 319 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Azn|shekzeer"] = { 6, 8, 127, 328 },
			["Tail|razorfen"] = { 6, 8, 127, 324 },
			["Dmforboost|garalon"] = { 6, 6, 127, 328 },
			["Shoe|shekzeer"] = { 6, 6, 127, 328 },
			["Hapless|everlook"] = { 1, 0, 4, 319 },
			["Вполпинка|flamegor"] = { 1, 0, 4, 319 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 11, 10, 52, 1194 },
			["Ivonsa|garalon"] = { 11, 10, 63, 1194 },
			["Kream|shekzeer"] = { 6, 14, -33, 1116 },
			["Цианидвектор|flamegor"] = { 6, 14, -58, 1111 },
			["Gavno|shekzeer"] = { 15, 2, 66, 1161 },
			["ßonnießlue|shekzeer"] = { 15, 2, 66, 1161 },
			["Azn|shekzeer"] = { 6, 8, 127, 328 },
			["Tail|razorfen"] = { 6, 8, 127, 324 },
			["Talbyfirst|shekzeer"] = { 9, 5, 55, 1120 },
			["Biggestegoeu|shekzeer"] = { 6, 7, -63, 1168 },
			["Savexx|shekzeer"] = { 5, 8, 11, 1186 },
			["Dmforboost|garalon"] = { 6, 6, 127, 328 },
			["Shoe|shekzeer"] = { 6, 6, 127, 328 },
			["Abdiwallahi|shekzeer"] = { 8, 3, 45, 1006 },
			["Madapasaax|shekzeer"] = { 6, 5, -67, 1186 },
			["Brazqrx|shekzeer"] = { 5, 5, 8, 1305 },
			["Taillung|shekzeer"] = { 5, 5, -68, 1276 },
			["Frannkytv|shekzeer"] = { 1, 8, -69, 1201 },
			["Myk|shekzeer"] = { 1, 6, -34, 1210 },
			["Jaakùx|shekzeer"] = { 3, 3, 55, 1095 },
			["Judithx|shekzeer"] = { 3, 3, -4, 1096 },
			["Karnex|shekzeer"] = { 2, 4, -27, 1186 },
			["Derxibro|shekzeer"] = { 2, 3, -23, 1317 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 32, 1362 },
			["Sixpackpeute|shekzeer"] = { 1, 4, 18, 1209 },
			["Chakrasan|shekzeer"] = { 2, 0, 29, 1134 },
			["Heyblinkin|shekzeer"] = { 2, 0, 33, 1139 },
			["Smashbangz|shekzeer"] = { 0, 2, -12, 1290 },
			["Commitment|shekzeer"] = { 0, 1, -7, 1273 },
			["Hapless|everlook"] = { 1, 0, 4, 319 },
			["Jrabbit|shekzeer"] = { 0, 1, -2, 1186 },
			["Warox|shekzeer"] = { 0, 1, 0, 1195 },
			["Yhwatch|shekzeer"] = { 1, 0, 6, 1301 },
			["Вполпинка|flamegor"] = { 1, 0, 4, 319 },
		},
	},
}

