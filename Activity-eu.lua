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
	built = 1797782423,
	builtText = "2026-12-20 11:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Набрудершафт|flamegor"] = { 0, 2, 0, 3 },
			["Чикинеса|flamegor"] = { 0, 1, 0, 9 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Alesant|shekzeer"] = { 3, 0, 25, 106 },
			["Fünfgizelp|everlook"] = { 2, 1, 23, 106 },
			["Набрудершафт|flamegor"] = { 0, 2, 0, 3 },
			["Чикинеса|flamegor"] = { 0, 1, 0, 9 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Alesant|shekzeer"] = { 3, 0, 25, 106 },
			["Fünfgizelp|everlook"] = { 2, 1, 23, 106 },
			["Набрудершафт|flamegor"] = { 0, 2, 0, 3 },
			["Чикинеса|flamegor"] = { 0, 1, 0, 9 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Alesant|shekzeer"] = { 3, 0, 25, 106 },
			["Fünfgizelp|everlook"] = { 2, 1, 23, 106 },
			["Набрудершафт|flamegor"] = { 0, 2, 0, 3 },
			["Чикинеса|flamegor"] = { 0, 1, 0, 9 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Santanå|shekzeer"] = { 14, 15, 293, 1006 },
			["Lilrooster|shekzeer"] = { 14, 9, 14, 1006 },
			["Karnex|shekzeer"] = { 5, 8, -43, 826 },
			["Mythrugun|garalon"] = { 2, 9, -66, 1006 },
			["Tsukuyommi|garalon"] = { 2, 9, -66, 1007 },
			["Struviouse|hoptallus"] = { 5, 5, 76, 1337 },
			["Alesant|shekzeer"] = { 4, 3, 2, 106 },
			["Keyoo|shekzeer"] = { 4, 3, 10, 997 },
			["Derxibro|shekzeer"] = { 1, 5, -36, 1200 },
			["Injurieux|shekzeer"] = { 1, 5, -23, 1179 },
			["Cavitas|everlook"] = { 4, 0, 14, 1038 },
			["Maestrø|shekzeer"] = { 4, 0, 28, 1224 },
			["Savexx|shekzeer"] = { 3, 1, 34, 971 },
			["Sofear|everlook"] = { 3, 1, 34, 1004 },
			["ßonnießlue|shekzeer"] = { 4, 0, 25, 1226 },
			["Xuen|everlook"] = { 4, 0, 16, 1038 },
			["Fünfgizelp|everlook"] = { 2, 1, 23, 106 },
			["Tilirao|mirage-raceway"] = { 0, 3, 0, 1006 },
			["Clméns|auberdine"] = { 0, 2, -15, 1072 },
			["Frannkytv|shekzeer"] = { 2, 0, 17, 1137 },
			["Hc|shekzeer"] = { 2, 0, 18, 1144 },
			["Josax|mirage-raceway"] = { 0, 2, -21, 1066 },
			["Набрудершафт|flamegor"] = { 0, 2, 0, 3 },
			["Demachaux|everlook"] = { 0, 1, -6, 1006 },
			["Чикинеса|flamegor"] = { 0, 1, 0, 9 },
		},
	},
}

