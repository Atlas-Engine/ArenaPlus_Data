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
	built = 1797732032,
	builtText = "2026-12-19 09:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 10, 6, 14, 167 },
			["Santanå|shekzeer"] = { 10, 6, 218, 167 },
			["Mythrugun|garalon"] = { 2, 9, -66, 167 },
			["Tsukuyommi|garalon"] = { 2, 9, -66, 167 },
			["Keyoo|shekzeer"] = { 4, 3, 10, 157 },
			["Karnex|shekzeer"] = { 4, 2, 4, 167 },
			["Savexx|shekzeer"] = { 3, 1, 34, 131 },
			["Sofear|everlook"] = { 3, 1, 34, 164 },
			["Tilirao|mirage-raceway"] = { 0, 3, 0, 167 },
			["Demachaux|everlook"] = { 0, 1, -6, 167 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 14, 9, 14, 167 },
			["Santanå|shekzeer"] = { 14, 9, 310, 167 },
			["Karnex|shekzeer"] = { 5, 7, -28, 167 },
			["Mythrugun|garalon"] = { 2, 9, -66, 167 },
			["Tsukuyommi|garalon"] = { 2, 9, -66, 167 },
			["Keyoo|shekzeer"] = { 4, 3, 10, 157 },
			["Injurieux|shekzeer"] = { 1, 5, -23, 339 },
			["Alesant|shekzeer"] = { 1, 3, -23, 358 },
			["Cavitas|everlook"] = { 4, 0, 14, 198 },
			["Savexx|shekzeer"] = { 3, 1, 34, 131 },
			["Sofear|everlook"] = { 3, 1, 34, 164 },
			["Xuen|everlook"] = { 4, 0, 16, 198 },
			["Tilirao|mirage-raceway"] = { 0, 3, 0, 167 },
			["Clméns|auberdine"] = { 0, 2, -15, 232 },
			["Frannkytv|shekzeer"] = { 2, 0, 17, 298 },
			["Hc|shekzeer"] = { 2, 0, 18, 305 },
			["Josax|mirage-raceway"] = { 0, 2, -21, 226 },
			["Demachaux|everlook"] = { 0, 1, -6, 167 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Santanå|shekzeer"] = { 14, 15, 293, 167 },
			["Lilrooster|shekzeer"] = { 14, 9, 14, 167 },
			["Karnex|shekzeer"] = { 5, 7, -28, 167 },
			["Mythrugun|garalon"] = { 2, 9, -66, 167 },
			["Tsukuyommi|garalon"] = { 2, 9, -66, 167 },
			["Struviouse|hoptallus"] = { 5, 5, 76, 497 },
			["Keyoo|shekzeer"] = { 4, 3, 10, 157 },
			["Derxibro|shekzeer"] = { 1, 5, -36, 361 },
			["Injurieux|shekzeer"] = { 1, 5, -23, 339 },
			["Alesant|shekzeer"] = { 1, 3, -23, 358 },
			["Cavitas|everlook"] = { 4, 0, 14, 198 },
			["Maestrø|shekzeer"] = { 4, 0, 28, 384 },
			["Savexx|shekzeer"] = { 3, 1, 34, 131 },
			["Sofear|everlook"] = { 3, 1, 34, 164 },
			["ßonnießlue|shekzeer"] = { 4, 0, 25, 386 },
			["Xuen|everlook"] = { 4, 0, 16, 198 },
			["Tilirao|mirage-raceway"] = { 0, 3, 0, 167 },
			["Clméns|auberdine"] = { 0, 2, -15, 232 },
			["Frannkytv|shekzeer"] = { 2, 0, 17, 298 },
			["Hc|shekzeer"] = { 2, 0, 18, 305 },
			["Josax|mirage-raceway"] = { 0, 2, -21, 226 },
			["Demachaux|everlook"] = { 0, 1, -6, 167 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Santanå|shekzeer"] = { 14, 15, 293, 167 },
			["Lilrooster|shekzeer"] = { 14, 9, 14, 167 },
			["Karnex|shekzeer"] = { 5, 7, -28, 167 },
			["Mythrugun|garalon"] = { 2, 9, -66, 167 },
			["Tsukuyommi|garalon"] = { 2, 9, -66, 167 },
			["Struviouse|hoptallus"] = { 5, 5, 76, 497 },
			["Keyoo|shekzeer"] = { 4, 3, 10, 157 },
			["Savexx|shekzeer"] = { 3, 4, 14, 131 },
			["Sofear|everlook"] = { 3, 4, 14, 164 },
			["Derxibro|shekzeer"] = { 1, 5, -36, 361 },
			["Injurieux|shekzeer"] = { 1, 5, -23, 339 },
			["Alesant|shekzeer"] = { 1, 3, -23, 358 },
			["Cavitas|everlook"] = { 4, 0, 14, 198 },
			["Maestrø|shekzeer"] = { 4, 0, 28, 384 },
			["ßonnießlue|shekzeer"] = { 4, 0, 25, 386 },
			["Xuen|everlook"] = { 4, 0, 16, 198 },
			["Angrycubanx|shekzeer"] = { 3, 0, 19, 756 },
			["Qwanya|shekzeer"] = { 3, 0, 19, 757 },
			["Tilirao|mirage-raceway"] = { 0, 3, 0, 167 },
			["Clméns|auberdine"] = { 0, 2, -15, 232 },
			["Frannkytv|shekzeer"] = { 2, 0, 17, 298 },
			["Hc|shekzeer"] = { 2, 0, 18, 305 },
			["Josax|mirage-raceway"] = { 0, 2, -21, 226 },
			["Demachaux|everlook"] = { 0, 1, -6, 167 },
			["Twarlx|shekzeer"] = { 0, 1, -2, 1427 },
		},
	},
}

