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
	built = 1797656420,
	builtText = "2026-12-19 12:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Twarlx|shekzeer"] = { 0, 1, -2, 166 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 5, 7, -20, 220 },
			["Frannkytv|shekzeer"] = { 5, 5, 19, 219 },
			["Allanaa|mirage-raceway"] = { 0, 5, 0, 282 },
			["Biggestegoeu|shekzeer"] = { 4, 0, 0, 234 },
			["Shlouh|shekzeer"] = { 1, 3, 11, 346 },
			["Twarlx|shekzeer"] = { 0, 2, -4, 166 },
			["Vercettixx|shekzeer"] = { 2, 0, 6, 324 },
		},
		[2] = {
			["Lazinka|norushen"] = { 10, 6, 13, 346 },
			["Rbgme|norushen"] = { 8, 6, 4, 346 },
			["Screwedup|norushen"] = { 8, 6, 3, 346 },
			["Screwella|firemaw"] = { 0, 7, 0, 346 },
			["Doublecheese|shekzeer"] = { 4, 0, 92, 335 },
			["Frannkytv|shekzeer"] = { 0, 4, 0, 311 },
			["Helmetboy|shekzeer"] = { 4, 0, 77, 339 },
			["Srtdrippa|everlook"] = { 4, 0, 384, 320 },
			["Skorpiys|norushen"] = { 3, 0, 10, 346 },
			["Hekpo|norushen"] = { 0, 2, 0, 346 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 13, 11, 3, 220 },
			["Biggestegoeu|shekzeer"] = { 19, 4, -41, 234 },
			["Challedge|garalon"] = { 8, 10, 25, 383 },
			["Elimia|garalon"] = { 8, 10, 25, 378 },
			["Lilrooster|shekzeer"] = { 9, 7, -11, 391 },
			["Reginalds|shekzeer"] = { 3, 10, -16, 375 },
			["Bozzclqwnx|shekzeer"] = { 7, 4, 21, 375 },
			["Frannkytv|shekzeer"] = { 5, 5, 19, 219 },
			["Thepríest|mirage-raceway"] = { 5, 5, -23, 410 },
			["Сэнжер|flamegor"] = { 3, 6, 2, 376 },
			["Алыйсокол|flamegor"] = { 5, 2, 20, 526 },
			["Дэрмейстер|flamegor"] = { 0, 6, -29, 505 },
			["Allanaa|mirage-raceway"] = { 0, 5, 0, 282 },
			["Daddylloyd|garalon"] = { 0, 4, -10, 540 },
			["Deepfull|shekzeer"] = { 1, 3, 6, 383 },
			["Doublecheese|shekzeer"] = { 3, 1, 2, 579 },
			["Shlouh|shekzeer"] = { 1, 3, 11, 346 },
			["Srtx|shekzeer"] = { 3, 1, 4, 560 },
			["Afrai|norushen"] = { 1, 2, 18, 440 },
			["Shockpowé|shekzeer"] = { 0, 3, -12, 610 },
			["Lemurians|garalon"] = { 0, 2, -2, 575 },
			["Twarlx|shekzeer"] = { 0, 2, -4, 166 },
			["Vercettixx|shekzeer"] = { 2, 0, 6, 324 },
			["Satåna|shekzeer"] = { 1, 0, 3, 362 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 3, 362 },
		},
		[2] = {
			["Holylax|garalon"] = { 24, 17, 11, 394 },
			["Lazinka|norushen"] = { 21, 17, 3, 346 },
			["Rbgme|norushen"] = { 19, 17, -4, 346 },
			["Screwedup|norushen"] = { 19, 17, -10, 346 },
			["Exhale|hoptallus"] = { 16, 14, -2, 414 },
			["Aramorth|mirage-raceway"] = { 18, 11, 13, 395 },
			["Skorpiys|norushen"] = { 9, 6, -1, 346 },
			["Screwella|firemaw"] = { 0, 7, 0, 346 },
			["Melatonin|everlook"] = { 3, 3, -5, 477 },
			["Longshen|everlook"] = { 0, 5, 0, 435 },
			["Doublecheese|shekzeer"] = { 4, 0, 92, 335 },
			["Frannkytv|shekzeer"] = { 0, 4, 0, 311 },
			["Helmetboy|shekzeer"] = { 4, 0, 77, 339 },
			["Srtdrippa|everlook"] = { 4, 0, 384, 320 },
			["Hekpo|norushen"] = { 0, 2, 0, 346 },
			["Inhale|hoptallus"] = { 0, 2, 0, 394 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 13, 11, 3, 220 },
			["Biggestegoeu|shekzeer"] = { 19, 4, -41, 234 },
			["Challedge|garalon"] = { 8, 10, 25, 383 },
			["Elimia|garalon"] = { 8, 10, 25, 378 },
			["Lilrooster|shekzeer"] = { 9, 7, -11, 391 },
			["Reginalds|shekzeer"] = { 3, 10, -16, 375 },
			["Bozzclqwnx|shekzeer"] = { 7, 4, 21, 375 },
			["Frannkytv|shekzeer"] = { 5, 5, 19, 219 },
			["Thepríest|mirage-raceway"] = { 5, 5, -23, 410 },
			["Сэнжер|flamegor"] = { 3, 6, 2, 376 },
			["Алыйсокол|flamegor"] = { 5, 2, 20, 526 },
			["Дэрмейстер|flamegor"] = { 0, 6, -29, 505 },
			["Allanaa|mirage-raceway"] = { 0, 5, 0, 282 },
			["Daddylloyd|garalon"] = { 0, 4, -10, 540 },
			["Deepfull|shekzeer"] = { 1, 3, 6, 383 },
			["Doublecheese|shekzeer"] = { 3, 1, 2, 579 },
			["Shlouh|shekzeer"] = { 1, 3, 11, 346 },
			["Srtx|shekzeer"] = { 3, 1, 4, 560 },
			["Afrai|norushen"] = { 1, 2, 18, 440 },
			["Shockpowé|shekzeer"] = { 0, 3, -12, 610 },
			["Lemurians|garalon"] = { 0, 2, -2, 575 },
			["Twarlx|shekzeer"] = { 0, 2, -4, 166 },
			["Vercettixx|shekzeer"] = { 2, 0, 6, 324 },
			["Satåna|shekzeer"] = { 1, 0, 3, 362 },
			["Tilirao|mirage-raceway"] = { 0, 1, 0, 1426 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 3, 362 },
		},
		[2] = {
			["Holylax|garalon"] = { 24, 17, 11, 394 },
			["Lazinka|norushen"] = { 21, 17, 3, 346 },
			["Rbgme|norushen"] = { 19, 17, -4, 346 },
			["Screwedup|norushen"] = { 19, 17, -10, 346 },
			["Exhale|hoptallus"] = { 16, 14, -2, 414 },
			["Aramorth|mirage-raceway"] = { 18, 11, 13, 395 },
			["Skorpiys|norushen"] = { 9, 6, -1, 346 },
			["Screwella|firemaw"] = { 0, 7, 0, 346 },
			["Melatonin|everlook"] = { 3, 3, -5, 477 },
			["Longshen|everlook"] = { 0, 5, 0, 435 },
			["Doublecheese|shekzeer"] = { 4, 0, 92, 335 },
			["Frannkytv|shekzeer"] = { 0, 4, 0, 311 },
			["Helmetboy|shekzeer"] = { 4, 0, 77, 339 },
			["Srtdrippa|everlook"] = { 4, 0, 384, 320 },
			["Hekpo|norushen"] = { 0, 2, 0, 346 },
			["Inhale|hoptallus"] = { 0, 2, 0, 394 },
		},
	},
}

