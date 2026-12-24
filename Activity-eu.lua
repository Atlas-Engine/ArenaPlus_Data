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
	built = 1798135222,
	builtText = "2026-12-24 01:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Azn|shekzeer"] = { 1, 3, 20, 268 },
			["Tail|razorfen"] = { 1, 3, 20, 264 },
			["Dmforboost|garalon"] = { 2, 1, 41, 268 },
			["Shoe|shekzeer"] = { 2, 1, 41, 268 },
			["Hapless|everlook"] = { 1, 0, 4, 259 },
			["Вполпинка|flamegor"] = { 1, 0, 4, 259 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Azn|shekzeer"] = { 6, 8, 127, 268 },
			["Tail|razorfen"] = { 6, 8, 127, 264 },
			["Dmforboost|garalon"] = { 6, 6, 127, 268 },
			["Shoe|shekzeer"] = { 6, 6, 127, 268 },
			["Hapless|everlook"] = { 1, 0, 4, 259 },
			["Вполпинка|flamegor"] = { 1, 0, 4, 259 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 11, 10, 52, 1134 },
			["Ivonsa|garalon"] = { 11, 10, 63, 1134 },
			["Kream|shekzeer"] = { 6, 14, -33, 1056 },
			["Цианидвектор|flamegor"] = { 6, 14, -58, 1051 },
			["Gavno|shekzeer"] = { 15, 2, 66, 1101 },
			["ßonnießlue|shekzeer"] = { 15, 2, 66, 1101 },
			["Azn|shekzeer"] = { 6, 8, 127, 268 },
			["Tail|razorfen"] = { 6, 8, 127, 264 },
			["Talbyfirst|shekzeer"] = { 9, 5, 55, 1060 },
			["Biggestegoeu|shekzeer"] = { 6, 7, -63, 1108 },
			["Savexx|shekzeer"] = { 5, 8, 11, 1126 },
			["Dmforboost|garalon"] = { 6, 6, 127, 268 },
			["Shoe|shekzeer"] = { 6, 6, 127, 268 },
			["Abdiwallahi|shekzeer"] = { 8, 3, 45, 946 },
			["Madapasaax|shekzeer"] = { 6, 5, -67, 1126 },
			["Taillung|shekzeer"] = { 6, 5, -63, 1216 },
			["Brazqrx|shekzeer"] = { 5, 5, 8, 1245 },
			["Frannkytv|shekzeer"] = { 1, 8, -69, 1141 },
			["Myk|shekzeer"] = { 1, 6, -34, 1150 },
			["Jaakùx|shekzeer"] = { 3, 3, 55, 1035 },
			["Judithx|shekzeer"] = { 3, 3, -4, 1036 },
			["Karnex|shekzeer"] = { 2, 4, -27, 1126 },
			["Derxibro|shekzeer"] = { 2, 3, -23, 1257 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 32, 1302 },
			["Sixpackpeute|shekzeer"] = { 1, 4, 18, 1149 },
			["Chakrasan|shekzeer"] = { 2, 0, 29, 1074 },
			["Heyblinkin|shekzeer"] = { 2, 0, 33, 1079 },
			["Smashbangz|shekzeer"] = { 0, 2, -12, 1230 },
			["Commitment|shekzeer"] = { 0, 1, -7, 1213 },
			["Hapless|everlook"] = { 1, 0, 4, 259 },
			["Jrabbit|shekzeer"] = { 0, 1, -2, 1126 },
			["Keyoo|shekzeer"] = { 0, 1, -5, 1402 },
			["Warox|shekzeer"] = { 0, 1, 0, 1135 },
			["Yhwatch|shekzeer"] = { 1, 0, 6, 1241 },
			["Вполпинка|flamegor"] = { 1, 0, 4, 259 },
		},
	},
}

