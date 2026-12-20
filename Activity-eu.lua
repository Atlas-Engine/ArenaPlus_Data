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
	built = 1797775240,
	builtText = "2026-12-20 09:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Karnex|shekzeer"] = { 0, 1, -15, 707 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Santanå|shekzeer"] = { 14, 15, 293, 887 },
			["Lilrooster|shekzeer"] = { 14, 9, 14, 887 },
			["Karnex|shekzeer"] = { 5, 8, -43, 707 },
			["Mythrugun|garalon"] = { 2, 9, -66, 887 },
			["Tsukuyommi|garalon"] = { 2, 9, -66, 888 },
			["Struviouse|hoptallus"] = { 5, 5, 76, 1217 },
			["Keyoo|shekzeer"] = { 4, 3, 10, 877 },
			["Derxibro|shekzeer"] = { 1, 5, -36, 1081 },
			["Injurieux|shekzeer"] = { 1, 5, -23, 1059 },
			["Alesant|shekzeer"] = { 1, 3, -23, 1079 },
			["Cavitas|everlook"] = { 4, 0, 14, 918 },
			["Maestrø|shekzeer"] = { 4, 0, 28, 1105 },
			["Savexx|shekzeer"] = { 3, 1, 34, 851 },
			["Sofear|everlook"] = { 3, 1, 34, 884 },
			["ßonnießlue|shekzeer"] = { 4, 0, 25, 1106 },
			["Xuen|everlook"] = { 4, 0, 16, 918 },
			["Tilirao|mirage-raceway"] = { 0, 3, 0, 887 },
			["Clméns|auberdine"] = { 0, 2, -15, 952 },
			["Frannkytv|shekzeer"] = { 2, 0, 17, 1018 },
			["Hc|shekzeer"] = { 2, 0, 18, 1025 },
			["Josax|mirage-raceway"] = { 0, 2, -21, 946 },
			["Demachaux|everlook"] = { 0, 1, -6, 887 },
		},
	},
}

