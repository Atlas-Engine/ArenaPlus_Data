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
	built = 1797735622,
	builtText = "2026-12-19 10:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Karnex|shekzeer"] = { 0, 1, -15, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Karnex|shekzeer"] = { 0, 1, -15, 46 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 10, 6, 14, 226 },
			["Santanå|shekzeer"] = { 10, 6, 218, 226 },
			["Mythrugun|garalon"] = { 2, 9, -66, 226 },
			["Tsukuyommi|garalon"] = { 2, 9, -66, 227 },
			["Karnex|shekzeer"] = { 4, 3, -11, 46 },
			["Keyoo|shekzeer"] = { 4, 3, 10, 217 },
			["Savexx|shekzeer"] = { 3, 1, 34, 191 },
			["Sofear|everlook"] = { 3, 1, 34, 224 },
			["Tilirao|mirage-raceway"] = { 0, 3, 0, 226 },
			["Cavitas|everlook"] = { 2, 0, 6, 258 },
			["Clméns|auberdine"] = { 0, 2, -15, 292 },
			["Frannkytv|shekzeer"] = { 2, 0, 17, 357 },
			["Josax|mirage-raceway"] = { 0, 2, -21, 286 },
			["Xuen|everlook"] = { 2, 0, 7, 258 },
			["Demachaux|everlook"] = { 0, 1, -6, 226 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Santanå|shekzeer"] = { 14, 15, 293, 226 },
			["Lilrooster|shekzeer"] = { 14, 9, 14, 226 },
			["Karnex|shekzeer"] = { 5, 8, -43, 46 },
			["Mythrugun|garalon"] = { 2, 9, -66, 226 },
			["Tsukuyommi|garalon"] = { 2, 9, -66, 227 },
			["Struviouse|hoptallus"] = { 5, 5, 76, 557 },
			["Keyoo|shekzeer"] = { 4, 3, 10, 217 },
			["Derxibro|shekzeer"] = { 1, 5, -36, 420 },
			["Injurieux|shekzeer"] = { 1, 5, -23, 399 },
			["Alesant|shekzeer"] = { 1, 3, -23, 418 },
			["Cavitas|everlook"] = { 4, 0, 14, 258 },
			["Maestrø|shekzeer"] = { 4, 0, 28, 444 },
			["Savexx|shekzeer"] = { 3, 1, 34, 191 },
			["Sofear|everlook"] = { 3, 1, 34, 224 },
			["ßonnießlue|shekzeer"] = { 4, 0, 25, 446 },
			["Xuen|everlook"] = { 4, 0, 16, 258 },
			["Tilirao|mirage-raceway"] = { 0, 3, 0, 226 },
			["Clméns|auberdine"] = { 0, 2, -15, 292 },
			["Frannkytv|shekzeer"] = { 2, 0, 17, 357 },
			["Hc|shekzeer"] = { 2, 0, 18, 364 },
			["Josax|mirage-raceway"] = { 0, 2, -21, 286 },
			["Demachaux|everlook"] = { 0, 1, -6, 226 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Santanå|shekzeer"] = { 14, 15, 293, 226 },
			["Lilrooster|shekzeer"] = { 14, 9, 14, 226 },
			["Karnex|shekzeer"] = { 5, 8, -43, 46 },
			["Mythrugun|garalon"] = { 2, 9, -66, 226 },
			["Tsukuyommi|garalon"] = { 2, 9, -66, 227 },
			["Struviouse|hoptallus"] = { 5, 5, 76, 557 },
			["Keyoo|shekzeer"] = { 4, 3, 10, 217 },
			["Savexx|shekzeer"] = { 3, 4, 14, 191 },
			["Sofear|everlook"] = { 3, 4, 14, 224 },
			["Derxibro|shekzeer"] = { 1, 5, -36, 420 },
			["Injurieux|shekzeer"] = { 1, 5, -23, 399 },
			["Alesant|shekzeer"] = { 1, 3, -23, 418 },
			["Cavitas|everlook"] = { 4, 0, 14, 258 },
			["Maestrø|shekzeer"] = { 4, 0, 28, 444 },
			["ßonnießlue|shekzeer"] = { 4, 0, 25, 446 },
			["Xuen|everlook"] = { 4, 0, 16, 258 },
			["Angrycubanx|shekzeer"] = { 3, 0, 19, 816 },
			["Qwanya|shekzeer"] = { 3, 0, 19, 817 },
			["Tilirao|mirage-raceway"] = { 0, 3, 0, 226 },
			["Clméns|auberdine"] = { 0, 2, -15, 292 },
			["Frannkytv|shekzeer"] = { 2, 0, 17, 357 },
			["Hc|shekzeer"] = { 2, 0, 18, 364 },
			["Josax|mirage-raceway"] = { 0, 2, -21, 286 },
			["Demachaux|everlook"] = { 0, 1, -6, 226 },
		},
	},
}

