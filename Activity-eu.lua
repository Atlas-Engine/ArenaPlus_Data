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
	built = 1797750027,
	builtText = "2026-12-20 02:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Karnex|shekzeer"] = { 0, 1, -15, 286 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 14, 9, 14, 466 },
			["Santanå|shekzeer"] = { 14, 9, 310, 466 },
			["Karnex|shekzeer"] = { 5, 8, -43, 286 },
			["Mythrugun|garalon"] = { 2, 9, -66, 466 },
			["Tsukuyommi|garalon"] = { 2, 9, -66, 467 },
			["Keyoo|shekzeer"] = { 4, 3, 10, 457 },
			["Derxibro|shekzeer"] = { 1, 5, -36, 661 },
			["Injurieux|shekzeer"] = { 1, 5, -23, 639 },
			["Alesant|shekzeer"] = { 1, 3, -23, 658 },
			["Cavitas|everlook"] = { 4, 0, 14, 498 },
			["Maestrø|shekzeer"] = { 4, 0, 28, 684 },
			["Savexx|shekzeer"] = { 3, 1, 34, 431 },
			["Sofear|everlook"] = { 3, 1, 34, 464 },
			["ßonnießlue|shekzeer"] = { 4, 0, 25, 686 },
			["Xuen|everlook"] = { 4, 0, 16, 498 },
			["Tilirao|mirage-raceway"] = { 0, 3, 0, 466 },
			["Clméns|auberdine"] = { 0, 2, -15, 532 },
			["Frannkytv|shekzeer"] = { 2, 0, 17, 598 },
			["Hc|shekzeer"] = { 2, 0, 18, 604 },
			["Josax|mirage-raceway"] = { 0, 2, -21, 526 },
			["Demachaux|everlook"] = { 0, 1, -6, 466 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Santanå|shekzeer"] = { 14, 15, 293, 466 },
			["Lilrooster|shekzeer"] = { 14, 9, 14, 466 },
			["Karnex|shekzeer"] = { 5, 8, -43, 286 },
			["Mythrugun|garalon"] = { 2, 9, -66, 466 },
			["Tsukuyommi|garalon"] = { 2, 9, -66, 467 },
			["Struviouse|hoptallus"] = { 5, 5, 76, 797 },
			["Keyoo|shekzeer"] = { 4, 3, 10, 457 },
			["Savexx|shekzeer"] = { 3, 4, 14, 431 },
			["Sofear|everlook"] = { 3, 4, 14, 464 },
			["Derxibro|shekzeer"] = { 1, 5, -36, 661 },
			["Injurieux|shekzeer"] = { 1, 5, -23, 639 },
			["Alesant|shekzeer"] = { 1, 3, -23, 658 },
			["Cavitas|everlook"] = { 4, 0, 14, 498 },
			["Maestrø|shekzeer"] = { 4, 0, 28, 684 },
			["ßonnießlue|shekzeer"] = { 4, 0, 25, 686 },
			["Xuen|everlook"] = { 4, 0, 16, 498 },
			["Angrycubanx|shekzeer"] = { 3, 0, 19, 1056 },
			["Qwanya|shekzeer"] = { 3, 0, 19, 1057 },
			["Tilirao|mirage-raceway"] = { 0, 3, 0, 466 },
			["Clméns|auberdine"] = { 0, 2, -15, 532 },
			["Frannkytv|shekzeer"] = { 2, 0, 17, 598 },
			["Hc|shekzeer"] = { 2, 0, 18, 604 },
			["Josax|mirage-raceway"] = { 0, 2, -21, 526 },
			["Demachaux|everlook"] = { 0, 1, -6, 466 },
		},
	},
}

