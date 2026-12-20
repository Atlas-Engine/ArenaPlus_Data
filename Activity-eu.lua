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
	built = 1797724828,
	builtText = "2026-12-19 07:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 10, 6, 14, 46 },
			["Santanå|shekzeer"] = { 10, 6, 218, 46 },
			["Mythrugun|garalon"] = { 2, 9, -66, 46 },
			["Tsukuyommi|garalon"] = { 2, 9, -66, 47 },
			["Keyoo|shekzeer"] = { 4, 3, 10, 37 },
			["Karnex|shekzeer"] = { 4, 2, 4, 46 },
			["Savexx|shekzeer"] = { 3, 1, 34, 11 },
			["Sofear|everlook"] = { 3, 1, 34, 44 },
			["Tilirao|mirage-raceway"] = { 0, 3, 0, 46 },
			["Demachaux|everlook"] = { 0, 1, -6, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 10, 6, 14, 46 },
			["Santanå|shekzeer"] = { 10, 6, 218, 46 },
			["Mythrugun|garalon"] = { 2, 9, -66, 46 },
			["Tsukuyommi|garalon"] = { 2, 9, -66, 47 },
			["Keyoo|shekzeer"] = { 4, 3, 10, 37 },
			["Karnex|shekzeer"] = { 4, 2, 4, 46 },
			["Savexx|shekzeer"] = { 3, 1, 34, 11 },
			["Sofear|everlook"] = { 3, 1, 34, 44 },
			["Tilirao|mirage-raceway"] = { 0, 3, 0, 46 },
			["Cavitas|everlook"] = { 2, 0, 6, 78 },
			["Clméns|auberdine"] = { 0, 2, -15, 112 },
			["Frannkytv|shekzeer"] = { 2, 0, 17, 178 },
			["Josax|mirage-raceway"] = { 0, 2, -21, 106 },
			["Xuen|everlook"] = { 2, 0, 7, 78 },
			["Demachaux|everlook"] = { 0, 1, -6, 46 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 14, 9, 14, 46 },
			["Santanå|shekzeer"] = { 14, 9, 310, 46 },
			["Karnex|shekzeer"] = { 5, 7, -28, 46 },
			["Mythrugun|garalon"] = { 2, 9, -66, 46 },
			["Tsukuyommi|garalon"] = { 2, 9, -66, 47 },
			["Keyoo|shekzeer"] = { 4, 3, 10, 37 },
			["Derxibro|shekzeer"] = { 1, 5, -36, 241 },
			["Injurieux|shekzeer"] = { 1, 5, -23, 219 },
			["Alesant|shekzeer"] = { 1, 3, -23, 238 },
			["Cavitas|everlook"] = { 4, 0, 14, 78 },
			["Maestrø|shekzeer"] = { 4, 0, 28, 264 },
			["Savexx|shekzeer"] = { 3, 1, 34, 11 },
			["Sofear|everlook"] = { 3, 1, 34, 44 },
			["ßonnießlue|shekzeer"] = { 4, 0, 25, 266 },
			["Xuen|everlook"] = { 4, 0, 16, 78 },
			["Tilirao|mirage-raceway"] = { 0, 3, 0, 46 },
			["Clméns|auberdine"] = { 0, 2, -15, 112 },
			["Frannkytv|shekzeer"] = { 2, 0, 17, 178 },
			["Hc|shekzeer"] = { 2, 0, 18, 184 },
			["Josax|mirage-raceway"] = { 0, 2, -21, 106 },
			["Demachaux|everlook"] = { 0, 1, -6, 46 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Santanå|shekzeer"] = { 14, 15, 293, 46 },
			["Lilrooster|shekzeer"] = { 14, 9, 14, 46 },
			["Karnex|shekzeer"] = { 5, 7, -28, 46 },
			["Mythrugun|garalon"] = { 2, 9, -66, 46 },
			["Tsukuyommi|garalon"] = { 2, 9, -66, 47 },
			["Struviouse|hoptallus"] = { 5, 5, 76, 377 },
			["Keyoo|shekzeer"] = { 4, 3, 10, 37 },
			["Savexx|shekzeer"] = { 3, 4, 14, 11 },
			["Sofear|everlook"] = { 3, 4, 14, 44 },
			["Derxibro|shekzeer"] = { 1, 5, -36, 241 },
			["Injurieux|shekzeer"] = { 1, 5, -23, 219 },
			["Alesant|shekzeer"] = { 1, 3, -23, 238 },
			["Cavitas|everlook"] = { 4, 0, 14, 78 },
			["Maestrø|shekzeer"] = { 4, 0, 28, 264 },
			["ßonnießlue|shekzeer"] = { 4, 0, 25, 266 },
			["Xuen|everlook"] = { 4, 0, 16, 78 },
			["Angrycubanx|shekzeer"] = { 3, 0, 19, 636 },
			["Qwanya|shekzeer"] = { 3, 0, 19, 637 },
			["Tilirao|mirage-raceway"] = { 0, 3, 0, 46 },
			["Clméns|auberdine"] = { 0, 2, -15, 112 },
			["Frannkytv|shekzeer"] = { 2, 0, 17, 178 },
			["Hc|shekzeer"] = { 2, 0, 18, 184 },
			["Josax|mirage-raceway"] = { 0, 2, -21, 106 },
			["Demachaux|everlook"] = { 0, 1, -6, 46 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Santanå|shekzeer"] = { 14, 15, 293, 46 },
			["Lilrooster|shekzeer"] = { 14, 9, 14, 46 },
			["Frannkytv|shekzeer"] = { 7, 5, 36, 178 },
			["Karnex|shekzeer"] = { 5, 7, -28, 46 },
			["Mythrugun|garalon"] = { 2, 9, -66, 46 },
			["Tsukuyommi|garalon"] = { 2, 9, -66, 47 },
			["Ivonsa|garalon"] = { 5, 5, 8, 1360 },
			["Struviouse|hoptallus"] = { 5, 5, 76, 377 },
			["Keyoo|shekzeer"] = { 4, 3, 10, 37 },
			["Savexx|shekzeer"] = { 3, 4, 14, 11 },
			["Sofear|everlook"] = { 3, 4, 14, 44 },
			["Derxibro|shekzeer"] = { 1, 5, -36, 241 },
			["Injurieux|shekzeer"] = { 1, 5, -23, 219 },
			["Allanaa|mirage-raceway"] = { 0, 5, 0, 1422 },
			["Alesant|shekzeer"] = { 1, 3, -23, 238 },
			["Biggestegoeu|shekzeer"] = { 4, 0, 0, 1374 },
			["Cavitas|everlook"] = { 4, 0, 14, 78 },
			["Maestrø|shekzeer"] = { 4, 0, 28, 264 },
			["ßonnießlue|shekzeer"] = { 4, 0, 25, 266 },
			["Xuen|everlook"] = { 4, 0, 16, 78 },
			["Angrycubanx|shekzeer"] = { 3, 0, 19, 636 },
			["Qwanya|shekzeer"] = { 3, 0, 19, 637 },
			["Tilirao|mirage-raceway"] = { 0, 3, 0, 46 },
			["Clméns|auberdine"] = { 0, 2, -15, 112 },
			["Hc|shekzeer"] = { 2, 0, 18, 184 },
			["Josax|mirage-raceway"] = { 0, 2, -21, 106 },
			["Demachaux|everlook"] = { 0, 1, -6, 46 },
			["Twarlx|shekzeer"] = { 0, 1, -2, 1306 },
		},
	},
}

