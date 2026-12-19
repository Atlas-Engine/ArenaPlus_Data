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
	built = 1797660022,
	builtText = "2026-12-19 01:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 5, 5, 19, 279 },
			["Ivonsa|garalon"] = { 5, 5, 8, 280 },
			["Allanaa|mirage-raceway"] = { 0, 5, 0, 342 },
			["Biggestegoeu|shekzeer"] = { 4, 0, 0, 294 },
			["Twarlx|shekzeer"] = { 0, 1, -2, 226 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 13, 11, 3, 280 },
			["Biggestegoeu|shekzeer"] = { 19, 4, -41, 294 },
			["Challedge|garalon"] = { 8, 10, 25, 443 },
			["Elimia|garalon"] = { 8, 10, 25, 438 },
			["Lilrooster|shekzeer"] = { 9, 7, -11, 451 },
			["Reginalds|shekzeer"] = { 3, 10, -16, 435 },
			["Bozzclqwnx|shekzeer"] = { 7, 4, 21, 435 },
			["Frannkytv|shekzeer"] = { 5, 5, 19, 279 },
			["Thepríest|mirage-raceway"] = { 5, 5, -23, 470 },
			["Сэнжер|flamegor"] = { 3, 6, 2, 436 },
			["Алыйсокол|flamegor"] = { 5, 2, 20, 586 },
			["Дэрмейстер|flamegor"] = { 0, 6, -29, 565 },
			["Allanaa|mirage-raceway"] = { 0, 5, 0, 342 },
			["Daddylloyd|garalon"] = { 0, 4, -10, 600 },
			["Deepfull|shekzeer"] = { 1, 3, 6, 443 },
			["Doublecheese|shekzeer"] = { 3, 1, 2, 639 },
			["Shlouh|shekzeer"] = { 1, 3, 11, 406 },
			["Srtx|shekzeer"] = { 3, 1, 4, 620 },
			["Afrai|norushen"] = { 1, 2, 18, 500 },
			["Shockpowé|shekzeer"] = { 0, 3, -12, 670 },
			["Lemurians|garalon"] = { 0, 2, -2, 635 },
			["Twarlx|shekzeer"] = { 0, 2, -4, 226 },
			["Vercettixx|shekzeer"] = { 2, 0, 6, 384 },
			["Satåna|shekzeer"] = { 1, 0, 3, 422 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 3, 422 },
		},
		[2] = {
			["Holylax|garalon"] = { 24, 17, 11, 454 },
			["Lazinka|norushen"] = { 21, 17, 3, 406 },
			["Rbgme|norushen"] = { 19, 17, -4, 406 },
			["Screwedup|norushen"] = { 19, 17, -10, 406 },
			["Exhale|hoptallus"] = { 16, 14, -2, 474 },
			["Aramorth|mirage-raceway"] = { 18, 11, 13, 455 },
			["Skorpiys|norushen"] = { 9, 6, -1, 406 },
			["Screwella|firemaw"] = { 0, 7, 0, 406 },
			["Melatonin|everlook"] = { 3, 3, -5, 537 },
			["Longshen|everlook"] = { 0, 5, 0, 495 },
			["Doublecheese|shekzeer"] = { 4, 0, 92, 395 },
			["Frannkytv|shekzeer"] = { 0, 4, 0, 371 },
			["Helmetboy|shekzeer"] = { 4, 0, 77, 399 },
			["Srtdrippa|everlook"] = { 4, 0, 384, 380 },
			["Hekpo|norushen"] = { 0, 2, 0, 406 },
			["Inhale|hoptallus"] = { 0, 2, 0, 454 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 13, 11, 3, 280 },
			["Biggestegoeu|shekzeer"] = { 19, 4, -41, 294 },
			["Challedge|garalon"] = { 8, 10, 25, 443 },
			["Elimia|garalon"] = { 8, 10, 25, 438 },
			["Lilrooster|shekzeer"] = { 9, 7, -11, 451 },
			["Reginalds|shekzeer"] = { 3, 10, -16, 435 },
			["Bozzclqwnx|shekzeer"] = { 7, 4, 21, 435 },
			["Frannkytv|shekzeer"] = { 5, 5, 19, 279 },
			["Thepríest|mirage-raceway"] = { 5, 5, -23, 470 },
			["Сэнжер|flamegor"] = { 3, 6, 2, 436 },
			["Алыйсокол|flamegor"] = { 5, 2, 20, 586 },
			["Дэрмейстер|flamegor"] = { 0, 6, -29, 565 },
			["Allanaa|mirage-raceway"] = { 0, 5, 0, 342 },
			["Daddylloyd|garalon"] = { 0, 4, -10, 600 },
			["Deepfull|shekzeer"] = { 1, 3, 6, 443 },
			["Doublecheese|shekzeer"] = { 3, 1, 2, 639 },
			["Shlouh|shekzeer"] = { 1, 3, 11, 406 },
			["Srtx|shekzeer"] = { 3, 1, 4, 620 },
			["Afrai|norushen"] = { 1, 2, 18, 500 },
			["Shockpowé|shekzeer"] = { 0, 3, -12, 670 },
			["Lemurians|garalon"] = { 0, 2, -2, 635 },
			["Twarlx|shekzeer"] = { 0, 2, -4, 226 },
			["Vercettixx|shekzeer"] = { 2, 0, 6, 384 },
			["Satåna|shekzeer"] = { 1, 0, 3, 422 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 3, 422 },
		},
		[2] = {
			["Holylax|garalon"] = { 24, 17, 11, 454 },
			["Lazinka|norushen"] = { 21, 17, 3, 406 },
			["Rbgme|norushen"] = { 19, 17, -4, 406 },
			["Screwedup|norushen"] = { 19, 17, -10, 406 },
			["Exhale|hoptallus"] = { 16, 14, -2, 474 },
			["Aramorth|mirage-raceway"] = { 18, 11, 13, 455 },
			["Skorpiys|norushen"] = { 9, 6, -1, 406 },
			["Screwella|firemaw"] = { 0, 7, 0, 406 },
			["Melatonin|everlook"] = { 3, 3, -5, 537 },
			["Longshen|everlook"] = { 0, 5, 0, 495 },
			["Doublecheese|shekzeer"] = { 4, 0, 92, 395 },
			["Frannkytv|shekzeer"] = { 0, 4, 0, 371 },
			["Helmetboy|shekzeer"] = { 4, 0, 77, 399 },
			["Srtdrippa|everlook"] = { 4, 0, 384, 380 },
			["Hekpo|norushen"] = { 0, 2, 0, 406 },
			["Inhale|hoptallus"] = { 0, 2, 0, 454 },
		},
	},
}

