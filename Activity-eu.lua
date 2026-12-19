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
	built = 1797667223,
	builtText = "2026-12-19 03:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Twarlx|shekzeer"] = { 0, 1, -2, 346 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 13, 11, 3, 400 },
			["Biggestegoeu|shekzeer"] = { 19, 4, -41, 414 },
			["Challedge|garalon"] = { 8, 10, 25, 563 },
			["Elimia|garalon"] = { 8, 10, 25, 558 },
			["Lilrooster|shekzeer"] = { 9, 7, -11, 571 },
			["Reginalds|shekzeer"] = { 3, 10, -16, 555 },
			["Bozzclqwnx|shekzeer"] = { 7, 4, 21, 555 },
			["Frannkytv|shekzeer"] = { 5, 5, 19, 399 },
			["Thepríest|mirage-raceway"] = { 5, 5, -23, 590 },
			["Сэнжер|flamegor"] = { 3, 6, 2, 556 },
			["Алыйсокол|flamegor"] = { 5, 2, 20, 706 },
			["Дэрмейстер|flamegor"] = { 0, 6, -29, 685 },
			["Allanaa|mirage-raceway"] = { 0, 5, 0, 462 },
			["Deepfull|shekzeer"] = { 1, 3, 6, 563 },
			["Shlouh|shekzeer"] = { 1, 3, 11, 526 },
			["Afrai|norushen"] = { 1, 2, 18, 620 },
			["Twarlx|shekzeer"] = { 0, 2, -4, 346 },
			["Vercettixx|shekzeer"] = { 2, 0, 6, 504 },
			["Satåna|shekzeer"] = { 1, 0, 3, 542 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 3, 542 },
		},
		[2] = {
			["Holylax|garalon"] = { 24, 17, 11, 574 },
			["Lazinka|norushen"] = { 21, 17, 3, 526 },
			["Rbgme|norushen"] = { 19, 17, -4, 526 },
			["Screwedup|norushen"] = { 19, 17, -10, 526 },
			["Exhale|hoptallus"] = { 16, 14, -2, 594 },
			["Aramorth|mirage-raceway"] = { 18, 11, 13, 576 },
			["Skorpiys|norushen"] = { 9, 6, -1, 526 },
			["Screwella|firemaw"] = { 0, 7, 0, 526 },
			["Melatonin|everlook"] = { 3, 3, -5, 657 },
			["Longshen|everlook"] = { 0, 5, 0, 616 },
			["Doublecheese|shekzeer"] = { 4, 0, 92, 515 },
			["Frannkytv|shekzeer"] = { 0, 4, 0, 491 },
			["Helmetboy|shekzeer"] = { 4, 0, 77, 519 },
			["Srtdrippa|everlook"] = { 4, 0, 384, 500 },
			["Hekpo|norushen"] = { 0, 2, 0, 526 },
			["Inhale|hoptallus"] = { 0, 2, 0, 574 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 13, 11, 3, 400 },
			["Biggestegoeu|shekzeer"] = { 19, 4, -41, 414 },
			["Challedge|garalon"] = { 8, 10, 25, 563 },
			["Elimia|garalon"] = { 8, 10, 25, 558 },
			["Lilrooster|shekzeer"] = { 9, 7, -11, 571 },
			["Reginalds|shekzeer"] = { 3, 10, -16, 555 },
			["Bozzclqwnx|shekzeer"] = { 7, 4, 21, 555 },
			["Frannkytv|shekzeer"] = { 5, 5, 19, 399 },
			["Thepríest|mirage-raceway"] = { 5, 5, -23, 590 },
			["Сэнжер|flamegor"] = { 3, 6, 2, 556 },
			["Алыйсокол|flamegor"] = { 5, 2, 20, 706 },
			["Дэрмейстер|flamegor"] = { 0, 6, -29, 685 },
			["Allanaa|mirage-raceway"] = { 0, 5, 0, 462 },
			["Daddylloyd|garalon"] = { 0, 4, -10, 720 },
			["Deepfull|shekzeer"] = { 1, 3, 6, 563 },
			["Doublecheese|shekzeer"] = { 3, 1, 2, 759 },
			["Shlouh|shekzeer"] = { 1, 3, 11, 526 },
			["Srtx|shekzeer"] = { 3, 1, 4, 740 },
			["Afrai|norushen"] = { 1, 2, 18, 620 },
			["Shockpowé|shekzeer"] = { 0, 3, -12, 790 },
			["Lemurians|garalon"] = { 0, 2, -2, 755 },
			["Twarlx|shekzeer"] = { 0, 2, -4, 346 },
			["Vercettixx|shekzeer"] = { 2, 0, 6, 504 },
			["Satåna|shekzeer"] = { 1, 0, 3, 542 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 3, 542 },
		},
		[2] = {
			["Holylax|garalon"] = { 24, 17, 11, 574 },
			["Lazinka|norushen"] = { 21, 17, 3, 526 },
			["Rbgme|norushen"] = { 19, 17, -4, 526 },
			["Screwedup|norushen"] = { 19, 17, -10, 526 },
			["Exhale|hoptallus"] = { 16, 14, -2, 594 },
			["Aramorth|mirage-raceway"] = { 18, 11, 13, 576 },
			["Skorpiys|norushen"] = { 9, 6, -1, 526 },
			["Screwella|firemaw"] = { 0, 7, 0, 526 },
			["Melatonin|everlook"] = { 3, 3, -5, 657 },
			["Longshen|everlook"] = { 0, 5, 0, 616 },
			["Doublecheese|shekzeer"] = { 4, 0, 92, 515 },
			["Frannkytv|shekzeer"] = { 0, 4, 0, 491 },
			["Helmetboy|shekzeer"] = { 4, 0, 77, 519 },
			["Srtdrippa|everlook"] = { 4, 0, 384, 500 },
			["Hekpo|norushen"] = { 0, 2, 0, 526 },
			["Inhale|hoptallus"] = { 0, 2, 0, 574 },
		},
	},
}

