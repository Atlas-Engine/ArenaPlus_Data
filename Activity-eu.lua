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
	built = 1797753625,
	builtText = "2026-12-20 03:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Karnex|shekzeer"] = { 0, 1, -15, 346 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 14, 9, 14, 526 },
			["Santanå|shekzeer"] = { 14, 9, 310, 526 },
			["Karnex|shekzeer"] = { 5, 8, -43, 346 },
			["Mythrugun|garalon"] = { 2, 9, -66, 526 },
			["Tsukuyommi|garalon"] = { 2, 9, -66, 527 },
			["Keyoo|shekzeer"] = { 4, 3, 10, 517 },
			["Injurieux|shekzeer"] = { 1, 5, -23, 699 },
			["Alesant|shekzeer"] = { 1, 3, -23, 718 },
			["Cavitas|everlook"] = { 4, 0, 14, 558 },
			["Savexx|shekzeer"] = { 3, 1, 34, 491 },
			["Sofear|everlook"] = { 3, 1, 34, 524 },
			["Xuen|everlook"] = { 4, 0, 16, 558 },
			["Tilirao|mirage-raceway"] = { 0, 3, 0, 526 },
			["Clméns|auberdine"] = { 0, 2, -15, 592 },
			["Frannkytv|shekzeer"] = { 2, 0, 17, 658 },
			["Hc|shekzeer"] = { 2, 0, 18, 664 },
			["Josax|mirage-raceway"] = { 0, 2, -21, 586 },
			["Demachaux|everlook"] = { 0, 1, -6, 526 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Santanå|shekzeer"] = { 14, 15, 293, 526 },
			["Lilrooster|shekzeer"] = { 14, 9, 14, 526 },
			["Karnex|shekzeer"] = { 5, 8, -43, 346 },
			["Mythrugun|garalon"] = { 2, 9, -66, 526 },
			["Tsukuyommi|garalon"] = { 2, 9, -66, 527 },
			["Struviouse|hoptallus"] = { 5, 5, 76, 857 },
			["Keyoo|shekzeer"] = { 4, 3, 10, 517 },
			["Savexx|shekzeer"] = { 3, 4, 14, 491 },
			["Sofear|everlook"] = { 3, 4, 14, 524 },
			["Derxibro|shekzeer"] = { 1, 5, -36, 720 },
			["Injurieux|shekzeer"] = { 1, 5, -23, 699 },
			["Alesant|shekzeer"] = { 1, 3, -23, 718 },
			["Cavitas|everlook"] = { 4, 0, 14, 558 },
			["Maestrø|shekzeer"] = { 4, 0, 28, 744 },
			["ßonnießlue|shekzeer"] = { 4, 0, 25, 746 },
			["Xuen|everlook"] = { 4, 0, 16, 558 },
			["Angrycubanx|shekzeer"] = { 3, 0, 19, 1116 },
			["Qwanya|shekzeer"] = { 3, 0, 19, 1117 },
			["Tilirao|mirage-raceway"] = { 0, 3, 0, 526 },
			["Clméns|auberdine"] = { 0, 2, -15, 592 },
			["Frannkytv|shekzeer"] = { 2, 0, 17, 658 },
			["Hc|shekzeer"] = { 2, 0, 18, 664 },
			["Josax|mirage-raceway"] = { 0, 2, -21, 586 },
			["Demachaux|everlook"] = { 0, 1, -6, 526 },
		},
	},
}

