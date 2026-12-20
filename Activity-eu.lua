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
	built = 1797768020,
	builtText = "2026-12-20 07:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Karnex|shekzeer"] = { 0, 1, -15, 586 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Santanå|shekzeer"] = { 14, 15, 293, 766 },
			["Lilrooster|shekzeer"] = { 14, 9, 14, 766 },
			["Karnex|shekzeer"] = { 5, 8, -43, 586 },
			["Mythrugun|garalon"] = { 2, 9, -66, 766 },
			["Tsukuyommi|garalon"] = { 2, 9, -66, 767 },
			["Struviouse|hoptallus"] = { 5, 5, 76, 1097 },
			["Keyoo|shekzeer"] = { 4, 3, 10, 757 },
			["Savexx|shekzeer"] = { 3, 4, 14, 731 },
			["Sofear|everlook"] = { 3, 4, 14, 764 },
			["Derxibro|shekzeer"] = { 1, 5, -36, 960 },
			["Injurieux|shekzeer"] = { 1, 5, -23, 939 },
			["Alesant|shekzeer"] = { 1, 3, -23, 958 },
			["Cavitas|everlook"] = { 4, 0, 14, 798 },
			["Maestrø|shekzeer"] = { 4, 0, 28, 984 },
			["ßonnießlue|shekzeer"] = { 4, 0, 25, 986 },
			["Xuen|everlook"] = { 4, 0, 16, 798 },
			["Angrycubanx|shekzeer"] = { 3, 0, 19, 1356 },
			["Qwanya|shekzeer"] = { 3, 0, 19, 1357 },
			["Tilirao|mirage-raceway"] = { 0, 3, 0, 766 },
			["Clméns|auberdine"] = { 0, 2, -15, 832 },
			["Frannkytv|shekzeer"] = { 2, 0, 17, 897 },
			["Hc|shekzeer"] = { 2, 0, 18, 904 },
			["Josax|mirage-raceway"] = { 0, 2, -21, 826 },
			["Demachaux|everlook"] = { 0, 1, -6, 766 },
		},
	},
}

