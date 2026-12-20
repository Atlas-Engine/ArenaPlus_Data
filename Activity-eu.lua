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
	built = 1797739223,
	builtText = "2026-12-19 11:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Karnex|shekzeer"] = { 0, 1, -15, 106 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 10, 6, 14, 286 },
			["Santanå|shekzeer"] = { 10, 6, 218, 286 },
			["Mythrugun|garalon"] = { 2, 9, -66, 286 },
			["Tsukuyommi|garalon"] = { 2, 9, -66, 287 },
			["Karnex|shekzeer"] = { 4, 3, -11, 106 },
			["Keyoo|shekzeer"] = { 4, 3, 10, 277 },
			["Savexx|shekzeer"] = { 3, 1, 34, 251 },
			["Sofear|everlook"] = { 3, 1, 34, 284 },
			["Tilirao|mirage-raceway"] = { 0, 3, 0, 286 },
			["Cavitas|everlook"] = { 2, 0, 6, 318 },
			["Clméns|auberdine"] = { 0, 2, -15, 352 },
			["Josax|mirage-raceway"] = { 0, 2, -21, 346 },
			["Xuen|everlook"] = { 2, 0, 7, 318 },
			["Demachaux|everlook"] = { 0, 1, -6, 286 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Santanå|shekzeer"] = { 14, 15, 293, 286 },
			["Lilrooster|shekzeer"] = { 14, 9, 14, 286 },
			["Karnex|shekzeer"] = { 5, 8, -43, 106 },
			["Mythrugun|garalon"] = { 2, 9, -66, 286 },
			["Tsukuyommi|garalon"] = { 2, 9, -66, 287 },
			["Struviouse|hoptallus"] = { 5, 5, 76, 617 },
			["Keyoo|shekzeer"] = { 4, 3, 10, 277 },
			["Derxibro|shekzeer"] = { 1, 5, -36, 480 },
			["Injurieux|shekzeer"] = { 1, 5, -23, 459 },
			["Alesant|shekzeer"] = { 1, 3, -23, 478 },
			["Cavitas|everlook"] = { 4, 0, 14, 318 },
			["Maestrø|shekzeer"] = { 4, 0, 28, 504 },
			["Savexx|shekzeer"] = { 3, 1, 34, 251 },
			["Sofear|everlook"] = { 3, 1, 34, 284 },
			["ßonnießlue|shekzeer"] = { 4, 0, 25, 506 },
			["Xuen|everlook"] = { 4, 0, 16, 318 },
			["Tilirao|mirage-raceway"] = { 0, 3, 0, 286 },
			["Clméns|auberdine"] = { 0, 2, -15, 352 },
			["Frannkytv|shekzeer"] = { 2, 0, 17, 417 },
			["Hc|shekzeer"] = { 2, 0, 18, 424 },
			["Josax|mirage-raceway"] = { 0, 2, -21, 346 },
			["Demachaux|everlook"] = { 0, 1, -6, 286 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Santanå|shekzeer"] = { 14, 15, 293, 286 },
			["Lilrooster|shekzeer"] = { 14, 9, 14, 286 },
			["Karnex|shekzeer"] = { 5, 8, -43, 106 },
			["Mythrugun|garalon"] = { 2, 9, -66, 286 },
			["Tsukuyommi|garalon"] = { 2, 9, -66, 287 },
			["Struviouse|hoptallus"] = { 5, 5, 76, 617 },
			["Keyoo|shekzeer"] = { 4, 3, 10, 277 },
			["Savexx|shekzeer"] = { 3, 4, 14, 251 },
			["Sofear|everlook"] = { 3, 4, 14, 284 },
			["Derxibro|shekzeer"] = { 1, 5, -36, 480 },
			["Injurieux|shekzeer"] = { 1, 5, -23, 459 },
			["Alesant|shekzeer"] = { 1, 3, -23, 478 },
			["Cavitas|everlook"] = { 4, 0, 14, 318 },
			["Maestrø|shekzeer"] = { 4, 0, 28, 504 },
			["ßonnießlue|shekzeer"] = { 4, 0, 25, 506 },
			["Xuen|everlook"] = { 4, 0, 16, 318 },
			["Angrycubanx|shekzeer"] = { 3, 0, 19, 876 },
			["Qwanya|shekzeer"] = { 3, 0, 19, 877 },
			["Tilirao|mirage-raceway"] = { 0, 3, 0, 286 },
			["Clméns|auberdine"] = { 0, 2, -15, 352 },
			["Frannkytv|shekzeer"] = { 2, 0, 17, 417 },
			["Hc|shekzeer"] = { 2, 0, 18, 424 },
			["Josax|mirage-raceway"] = { 0, 2, -21, 346 },
			["Demachaux|everlook"] = { 0, 1, -6, 286 },
		},
	},
}

