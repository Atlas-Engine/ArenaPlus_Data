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
	built = 1797728425,
	builtText = "2026-12-19 08:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 10, 6, 14, 106 },
			["Santanå|shekzeer"] = { 10, 6, 218, 106 },
			["Mythrugun|garalon"] = { 2, 9, -66, 106 },
			["Tsukuyommi|garalon"] = { 2, 9, -66, 107 },
			["Keyoo|shekzeer"] = { 4, 3, 10, 97 },
			["Karnex|shekzeer"] = { 4, 2, 4, 106 },
			["Savexx|shekzeer"] = { 3, 1, 34, 71 },
			["Sofear|everlook"] = { 3, 1, 34, 104 },
			["Tilirao|mirage-raceway"] = { 0, 3, 0, 106 },
			["Cavitas|everlook"] = { 2, 0, 6, 138 },
			["Clméns|auberdine"] = { 0, 2, -15, 172 },
			["Josax|mirage-raceway"] = { 0, 2, -21, 166 },
			["Xuen|everlook"] = { 2, 0, 7, 138 },
			["Demachaux|everlook"] = { 0, 1, -6, 106 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 14, 9, 14, 106 },
			["Santanå|shekzeer"] = { 14, 9, 310, 106 },
			["Karnex|shekzeer"] = { 5, 7, -28, 106 },
			["Mythrugun|garalon"] = { 2, 9, -66, 106 },
			["Tsukuyommi|garalon"] = { 2, 9, -66, 107 },
			["Keyoo|shekzeer"] = { 4, 3, 10, 97 },
			["Derxibro|shekzeer"] = { 1, 5, -36, 300 },
			["Injurieux|shekzeer"] = { 1, 5, -23, 279 },
			["Alesant|shekzeer"] = { 1, 3, -23, 298 },
			["Cavitas|everlook"] = { 4, 0, 14, 138 },
			["Maestrø|shekzeer"] = { 4, 0, 28, 324 },
			["Savexx|shekzeer"] = { 3, 1, 34, 71 },
			["Sofear|everlook"] = { 3, 1, 34, 104 },
			["ßonnießlue|shekzeer"] = { 4, 0, 25, 326 },
			["Xuen|everlook"] = { 4, 0, 16, 138 },
			["Tilirao|mirage-raceway"] = { 0, 3, 0, 106 },
			["Clméns|auberdine"] = { 0, 2, -15, 172 },
			["Frannkytv|shekzeer"] = { 2, 0, 17, 238 },
			["Hc|shekzeer"] = { 2, 0, 18, 244 },
			["Josax|mirage-raceway"] = { 0, 2, -21, 166 },
			["Demachaux|everlook"] = { 0, 1, -6, 106 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Santanå|shekzeer"] = { 14, 15, 293, 106 },
			["Lilrooster|shekzeer"] = { 14, 9, 14, 106 },
			["Karnex|shekzeer"] = { 5, 7, -28, 106 },
			["Mythrugun|garalon"] = { 2, 9, -66, 106 },
			["Tsukuyommi|garalon"] = { 2, 9, -66, 107 },
			["Struviouse|hoptallus"] = { 5, 5, 76, 437 },
			["Keyoo|shekzeer"] = { 4, 3, 10, 97 },
			["Savexx|shekzeer"] = { 3, 4, 14, 71 },
			["Sofear|everlook"] = { 3, 4, 14, 104 },
			["Derxibro|shekzeer"] = { 1, 5, -36, 300 },
			["Injurieux|shekzeer"] = { 1, 5, -23, 279 },
			["Alesant|shekzeer"] = { 1, 3, -23, 298 },
			["Cavitas|everlook"] = { 4, 0, 14, 138 },
			["Maestrø|shekzeer"] = { 4, 0, 28, 324 },
			["ßonnießlue|shekzeer"] = { 4, 0, 25, 326 },
			["Xuen|everlook"] = { 4, 0, 16, 138 },
			["Angrycubanx|shekzeer"] = { 3, 0, 19, 696 },
			["Qwanya|shekzeer"] = { 3, 0, 19, 697 },
			["Tilirao|mirage-raceway"] = { 0, 3, 0, 106 },
			["Clméns|auberdine"] = { 0, 2, -15, 172 },
			["Frannkytv|shekzeer"] = { 2, 0, 17, 238 },
			["Hc|shekzeer"] = { 2, 0, 18, 244 },
			["Josax|mirage-raceway"] = { 0, 2, -21, 166 },
			["Demachaux|everlook"] = { 0, 1, -6, 106 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Santanå|shekzeer"] = { 14, 15, 293, 106 },
			["Lilrooster|shekzeer"] = { 14, 9, 14, 106 },
			["Frannkytv|shekzeer"] = { 7, 5, 36, 238 },
			["Karnex|shekzeer"] = { 5, 7, -28, 106 },
			["Mythrugun|garalon"] = { 2, 9, -66, 106 },
			["Tsukuyommi|garalon"] = { 2, 9, -66, 107 },
			["Ivonsa|garalon"] = { 5, 5, 8, 1420 },
			["Struviouse|hoptallus"] = { 5, 5, 76, 437 },
			["Keyoo|shekzeer"] = { 4, 3, 10, 97 },
			["Savexx|shekzeer"] = { 3, 4, 14, 71 },
			["Sofear|everlook"] = { 3, 4, 14, 104 },
			["Derxibro|shekzeer"] = { 1, 5, -36, 300 },
			["Injurieux|shekzeer"] = { 1, 5, -23, 279 },
			["Alesant|shekzeer"] = { 1, 3, -23, 298 },
			["Biggestegoeu|shekzeer"] = { 4, 0, 0, 1434 },
			["Cavitas|everlook"] = { 4, 0, 14, 138 },
			["Maestrø|shekzeer"] = { 4, 0, 28, 324 },
			["ßonnießlue|shekzeer"] = { 4, 0, 25, 326 },
			["Xuen|everlook"] = { 4, 0, 16, 138 },
			["Angrycubanx|shekzeer"] = { 3, 0, 19, 696 },
			["Qwanya|shekzeer"] = { 3, 0, 19, 697 },
			["Tilirao|mirage-raceway"] = { 0, 3, 0, 106 },
			["Clméns|auberdine"] = { 0, 2, -15, 172 },
			["Hc|shekzeer"] = { 2, 0, 18, 244 },
			["Josax|mirage-raceway"] = { 0, 2, -21, 166 },
			["Demachaux|everlook"] = { 0, 1, -6, 106 },
			["Twarlx|shekzeer"] = { 0, 1, -2, 1366 },
		},
	},
}

