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
	built = 1797786024,
	builtText = "2026-12-20 12:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Albatrowss|shekzeer"] = { 1, 2, -33, 32 },
			["Alesant|shekzeer"] = { 2, 0, 40, 30 },
			["Conservé|shekzeer"] = { 1, 0, 18, 47 },
			["Fünfgizelp|everlook"] = { 1, 0, 22, 30 },
			["Kream|shekzeer"] = { 1, 0, 12, 4 },
			["Ludiwig|shekzeer"] = { 0, 1, -3, 21 },
			["Rodnichek|shekzeer"] = { 1, 0, 14, 32 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Alesant|shekzeer"] = { 5, 0, 65, 30 },
			["Fünfgizelp|everlook"] = { 3, 1, 45, 30 },
			["Albatrowss|shekzeer"] = { 1, 2, -33, 32 },
			["Набрудершафт|flamegor"] = { 0, 2, 0, 63 },
			["Conservé|shekzeer"] = { 1, 0, 18, 47 },
			["Kream|shekzeer"] = { 1, 0, 12, 4 },
			["Ludiwig|shekzeer"] = { 0, 1, -3, 21 },
			["Rodnichek|shekzeer"] = { 1, 0, 14, 32 },
			["Чикинеса|flamegor"] = { 0, 1, 0, 69 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Alesant|shekzeer"] = { 5, 0, 65, 30 },
			["Fünfgizelp|everlook"] = { 3, 1, 45, 30 },
			["Albatrowss|shekzeer"] = { 1, 2, -33, 32 },
			["Набрудершафт|flamegor"] = { 0, 2, 0, 63 },
			["Conservé|shekzeer"] = { 1, 0, 18, 47 },
			["Kream|shekzeer"] = { 1, 0, 12, 4 },
			["Ludiwig|shekzeer"] = { 0, 1, -3, 21 },
			["Rodnichek|shekzeer"] = { 1, 0, 14, 32 },
			["Чикинеса|flamegor"] = { 0, 1, 0, 69 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Alesant|shekzeer"] = { 5, 0, 65, 30 },
			["Fünfgizelp|everlook"] = { 3, 1, 45, 30 },
			["Albatrowss|shekzeer"] = { 1, 2, -33, 32 },
			["Набрудершафт|flamegor"] = { 0, 2, 0, 63 },
			["Conservé|shekzeer"] = { 1, 0, 18, 47 },
			["Kream|shekzeer"] = { 1, 0, 12, 4 },
			["Ludiwig|shekzeer"] = { 0, 1, -3, 21 },
			["Rodnichek|shekzeer"] = { 1, 0, 14, 32 },
			["Чикинеса|flamegor"] = { 0, 1, 0, 69 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Santanå|shekzeer"] = { 14, 15, 293, 1066 },
			["Lilrooster|shekzeer"] = { 14, 9, 14, 1066 },
			["Karnex|shekzeer"] = { 5, 8, -43, 886 },
			["Mythrugun|garalon"] = { 2, 9, -66, 1066 },
			["Tsukuyommi|garalon"] = { 2, 9, -66, 1067 },
			["Struviouse|hoptallus"] = { 5, 5, 76, 1397 },
			["Alesant|shekzeer"] = { 6, 3, 42, 30 },
			["Keyoo|shekzeer"] = { 4, 3, 10, 1057 },
			["Derxibro|shekzeer"] = { 1, 5, -36, 1260 },
			["Injurieux|shekzeer"] = { 1, 5, -23, 1239 },
			["Cavitas|everlook"] = { 4, 0, 14, 1098 },
			["Fünfgizelp|everlook"] = { 3, 1, 45, 30 },
			["Maestrø|shekzeer"] = { 4, 0, 28, 1284 },
			["Savexx|shekzeer"] = { 3, 1, 34, 1031 },
			["Sofear|everlook"] = { 3, 1, 34, 1064 },
			["ßonnießlue|shekzeer"] = { 4, 0, 25, 1286 },
			["Xuen|everlook"] = { 4, 0, 16, 1098 },
			["Albatrowss|shekzeer"] = { 1, 2, -33, 32 },
			["Tilirao|mirage-raceway"] = { 0, 3, 0, 1066 },
			["Clméns|auberdine"] = { 0, 2, -15, 1132 },
			["Frannkytv|shekzeer"] = { 2, 0, 17, 1197 },
			["Hc|shekzeer"] = { 2, 0, 18, 1204 },
			["Josax|mirage-raceway"] = { 0, 2, -21, 1126 },
			["Набрудершафт|flamegor"] = { 0, 2, 0, 63 },
			["Conservé|shekzeer"] = { 1, 0, 18, 47 },
			["Demachaux|everlook"] = { 0, 1, -6, 1066 },
			["Kream|shekzeer"] = { 1, 0, 12, 4 },
			["Ludiwig|shekzeer"] = { 0, 1, -3, 21 },
			["Rodnichek|shekzeer"] = { 1, 0, 14, 32 },
			["Чикинеса|flamegor"] = { 0, 1, 0, 69 },
		},
	},
}

