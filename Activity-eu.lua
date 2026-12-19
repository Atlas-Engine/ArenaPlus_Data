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
	built = 1797721230,
	builtText = "2026-12-19 06:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Cavitas|everlook"] = { 2, 0, 6, 18 },
			["Clméns|auberdine"] = { 0, 2, -15, 52 },
			["Josax|mirage-raceway"] = { 0, 2, -21, 46 },
			["Xuen|everlook"] = { 2, 0, 7, 18 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 4, 3, 0, 166 },
			["Santanå|shekzeer"] = { 4, 3, 92, 166 },
			["Injurieux|shekzeer"] = { 1, 5, -23, 159 },
			["Karnex|shekzeer"] = { 1, 5, -32, 166 },
			["Alesant|shekzeer"] = { 1, 3, -23, 178 },
			["Cavitas|everlook"] = { 4, 0, 14, 18 },
			["Xuen|everlook"] = { 4, 0, 16, 18 },
			["Clméns|auberdine"] = { 0, 2, -15, 52 },
			["Frannkytv|shekzeer"] = { 2, 0, 17, 118 },
			["Hc|shekzeer"] = { 2, 0, 18, 124 },
			["Josax|mirage-raceway"] = { 0, 2, -21, 46 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Santanå|shekzeer"] = { 4, 9, 75, 166 },
			["Struviouse|hoptallus"] = { 5, 5, 76, 317 },
			["Lilrooster|shekzeer"] = { 4, 3, 0, 166 },
			["Derxibro|shekzeer"] = { 1, 5, -36, 181 },
			["Injurieux|shekzeer"] = { 1, 5, -23, 159 },
			["Karnex|shekzeer"] = { 1, 5, -32, 166 },
			["Alesant|shekzeer"] = { 1, 3, -23, 178 },
			["Cavitas|everlook"] = { 4, 0, 14, 18 },
			["Maestrø|shekzeer"] = { 4, 0, 28, 204 },
			["ßonnießlue|shekzeer"] = { 4, 0, 25, 206 },
			["Xuen|everlook"] = { 4, 0, 16, 18 },
			["Clméns|auberdine"] = { 0, 2, -15, 52 },
			["Frannkytv|shekzeer"] = { 2, 0, 17, 118 },
			["Hc|shekzeer"] = { 2, 0, 18, 124 },
			["Josax|mirage-raceway"] = { 0, 2, -21, 46 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Santanå|shekzeer"] = { 4, 9, 75, 166 },
			["Struviouse|hoptallus"] = { 5, 5, 76, 317 },
			["Lilrooster|shekzeer"] = { 4, 3, 0, 166 },
			["Derxibro|shekzeer"] = { 1, 5, -36, 181 },
			["Injurieux|shekzeer"] = { 1, 5, -23, 159 },
			["Karnex|shekzeer"] = { 1, 5, -32, 166 },
			["Alesant|shekzeer"] = { 1, 3, -23, 178 },
			["Cavitas|everlook"] = { 4, 0, 14, 18 },
			["Maestrø|shekzeer"] = { 4, 0, 28, 204 },
			["ßonnießlue|shekzeer"] = { 4, 0, 25, 206 },
			["Xuen|everlook"] = { 4, 0, 16, 18 },
			["Angrycubanx|shekzeer"] = { 3, 0, 19, 576 },
			["Qwanya|shekzeer"] = { 3, 0, 19, 577 },
			["Savexx|shekzeer"] = { 0, 3, -20, 563 },
			["Sofear|everlook"] = { 0, 3, -20, 564 },
			["Clméns|auberdine"] = { 0, 2, -15, 52 },
			["Frannkytv|shekzeer"] = { 2, 0, 17, 118 },
			["Hc|shekzeer"] = { 2, 0, 18, 124 },
			["Josax|mirage-raceway"] = { 0, 2, -21, 46 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Santanå|shekzeer"] = { 4, 9, 75, 166 },
			["Frannkytv|shekzeer"] = { 7, 5, 36, 118 },
			["Ivonsa|garalon"] = { 5, 7, -20, 1300 },
			["Struviouse|hoptallus"] = { 5, 5, 76, 317 },
			["Lilrooster|shekzeer"] = { 4, 3, 0, 166 },
			["Derxibro|shekzeer"] = { 1, 5, -36, 181 },
			["Injurieux|shekzeer"] = { 1, 5, -23, 159 },
			["Karnex|shekzeer"] = { 1, 5, -32, 166 },
			["Allanaa|mirage-raceway"] = { 0, 5, 0, 1362 },
			["Alesant|shekzeer"] = { 1, 3, -23, 178 },
			["Biggestegoeu|shekzeer"] = { 4, 0, 0, 1314 },
			["Cavitas|everlook"] = { 4, 0, 14, 18 },
			["Maestrø|shekzeer"] = { 4, 0, 28, 204 },
			["Shlouh|shekzeer"] = { 1, 3, 11, 1426 },
			["ßonnießlue|shekzeer"] = { 4, 0, 25, 206 },
			["Xuen|everlook"] = { 4, 0, 16, 18 },
			["Angrycubanx|shekzeer"] = { 3, 0, 19, 576 },
			["Qwanya|shekzeer"] = { 3, 0, 19, 577 },
			["Savexx|shekzeer"] = { 0, 3, -20, 563 },
			["Sofear|everlook"] = { 0, 3, -20, 564 },
			["Clméns|auberdine"] = { 0, 2, -15, 52 },
			["Hc|shekzeer"] = { 2, 0, 18, 124 },
			["Josax|mirage-raceway"] = { 0, 2, -21, 46 },
			["Twarlx|shekzeer"] = { 0, 2, -4, 1246 },
			["Vercettixx|shekzeer"] = { 2, 0, 6, 1404 },
		},
		[2] = {
			["Lazinka|norushen"] = { 10, 6, 13, 1426 },
			["Rbgme|norushen"] = { 8, 6, 4, 1426 },
			["Screwedup|norushen"] = { 8, 6, 3, 1426 },
			["Screwella|firemaw"] = { 0, 7, 0, 1426 },
			["Doublecheese|shekzeer"] = { 4, 0, 92, 1415 },
			["Frannkytv|shekzeer"] = { 0, 4, 0, 1391 },
			["Helmetboy|shekzeer"] = { 4, 0, 77, 1419 },
			["Srtdrippa|everlook"] = { 4, 0, 384, 1400 },
			["Skorpiys|norushen"] = { 3, 0, 10, 1426 },
			["Hekpo|norushen"] = { 0, 2, 0, 1426 },
		},
	},
}

