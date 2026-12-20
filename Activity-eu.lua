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
	built = 1797760825,
	builtText = "2026-12-20 05:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 10, 6, 14, 646 },
			["Santanå|shekzeer"] = { 10, 6, 218, 646 },
			["Mythrugun|garalon"] = { 2, 9, -66, 646 },
			["Tsukuyommi|garalon"] = { 2, 9, -66, 647 },
			["Karnex|shekzeer"] = { 4, 3, -11, 466 },
			["Keyoo|shekzeer"] = { 4, 3, 10, 637 },
			["Savexx|shekzeer"] = { 3, 1, 34, 611 },
			["Sofear|everlook"] = { 3, 1, 34, 644 },
			["Tilirao|mirage-raceway"] = { 0, 3, 0, 646 },
			["Cavitas|everlook"] = { 2, 0, 6, 678 },
			["Clméns|auberdine"] = { 0, 2, -15, 712 },
			["Josax|mirage-raceway"] = { 0, 2, -21, 706 },
			["Xuen|everlook"] = { 2, 0, 7, 678 },
			["Demachaux|everlook"] = { 0, 1, -6, 646 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Santanå|shekzeer"] = { 14, 15, 293, 646 },
			["Lilrooster|shekzeer"] = { 14, 9, 14, 646 },
			["Karnex|shekzeer"] = { 5, 8, -43, 466 },
			["Mythrugun|garalon"] = { 2, 9, -66, 646 },
			["Tsukuyommi|garalon"] = { 2, 9, -66, 647 },
			["Struviouse|hoptallus"] = { 5, 5, 76, 977 },
			["Keyoo|shekzeer"] = { 4, 3, 10, 637 },
			["Savexx|shekzeer"] = { 3, 4, 14, 611 },
			["Sofear|everlook"] = { 3, 4, 14, 644 },
			["Derxibro|shekzeer"] = { 1, 5, -36, 840 },
			["Injurieux|shekzeer"] = { 1, 5, -23, 819 },
			["Alesant|shekzeer"] = { 1, 3, -23, 838 },
			["Cavitas|everlook"] = { 4, 0, 14, 678 },
			["Maestrø|shekzeer"] = { 4, 0, 28, 864 },
			["ßonnießlue|shekzeer"] = { 4, 0, 25, 866 },
			["Xuen|everlook"] = { 4, 0, 16, 678 },
			["Angrycubanx|shekzeer"] = { 3, 0, 19, 1236 },
			["Qwanya|shekzeer"] = { 3, 0, 19, 1237 },
			["Tilirao|mirage-raceway"] = { 0, 3, 0, 646 },
			["Clméns|auberdine"] = { 0, 2, -15, 712 },
			["Frannkytv|shekzeer"] = { 2, 0, 17, 778 },
			["Hc|shekzeer"] = { 2, 0, 18, 784 },
			["Josax|mirage-raceway"] = { 0, 2, -21, 706 },
			["Demachaux|everlook"] = { 0, 1, -6, 646 },
		},
	},
}

