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
	built = 1797674422,
	builtText = "2026-12-19 05:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 13, 11, 3, 520 },
			["Biggestegoeu|shekzeer"] = { 15, 3, -23, 534 },
			["Challedge|garalon"] = { 7, 9, 20, 683 },
			["Elimia|garalon"] = { 7, 9, 20, 678 },
			["Reginalds|shekzeer"] = { 3, 9, -12, 675 },
			["Bozzclqwnx|shekzeer"] = { 7, 4, 21, 675 },
			["Frannkytv|shekzeer"] = { 5, 5, 19, 519 },
			["Сэнжер|flamegor"] = { 3, 6, 2, 676 },
			["Thepríest|mirage-raceway"] = { 3, 5, -28, 710 },
			["Lilrooster|shekzeer"] = { 4, 2, -17, 691 },
			["Allanaa|mirage-raceway"] = { 0, 5, 0, 582 },
			["Deepfull|shekzeer"] = { 1, 3, 6, 683 },
			["Shlouh|shekzeer"] = { 1, 3, 11, 646 },
			["Twarlx|shekzeer"] = { 0, 2, -4, 466 },
			["Vercettixx|shekzeer"] = { 2, 0, 6, 624 },
			["Satåna|shekzeer"] = { 1, 0, 3, 662 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 3, 662 },
		},
		[2] = {
			["Lazinka|norushen"] = { 10, 6, 13, 646 },
			["Rbgme|norushen"] = { 8, 6, 4, 646 },
			["Screwedup|norushen"] = { 8, 6, 3, 646 },
			["Screwella|firemaw"] = { 0, 7, 0, 646 },
			["Doublecheese|shekzeer"] = { 4, 0, 92, 635 },
			["Frannkytv|shekzeer"] = { 0, 4, 0, 611 },
			["Helmetboy|shekzeer"] = { 4, 0, 77, 639 },
			["Srtdrippa|everlook"] = { 4, 0, 384, 620 },
			["Skorpiys|norushen"] = { 3, 0, 10, 646 },
			["Aramorth|mirage-raceway"] = { 2, 0, 6, 695 },
			["Exhale|hoptallus"] = { 2, 0, 6, 714 },
			["Hekpo|norushen"] = { 0, 2, 0, 646 },
			["Holylax|garalon"] = { 2, 0, 6, 694 },
			["Inhale|hoptallus"] = { 0, 2, 0, 694 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 13, 11, 3, 520 },
			["Biggestegoeu|shekzeer"] = { 19, 4, -41, 534 },
			["Challedge|garalon"] = { 8, 10, 25, 683 },
			["Elimia|garalon"] = { 8, 10, 25, 678 },
			["Lilrooster|shekzeer"] = { 9, 7, -11, 691 },
			["Reginalds|shekzeer"] = { 3, 10, -16, 675 },
			["Bozzclqwnx|shekzeer"] = { 7, 4, 21, 675 },
			["Frannkytv|shekzeer"] = { 5, 5, 19, 519 },
			["Thepríest|mirage-raceway"] = { 5, 5, -23, 710 },
			["Сэнжер|flamegor"] = { 3, 6, 2, 676 },
			["Алыйсокол|flamegor"] = { 5, 2, 20, 826 },
			["Дэрмейстер|flamegor"] = { 0, 6, -29, 805 },
			["Allanaa|mirage-raceway"] = { 0, 5, 0, 582 },
			["Daddylloyd|garalon"] = { 0, 4, -10, 840 },
			["Deepfull|shekzeer"] = { 1, 3, 6, 683 },
			["Doublecheese|shekzeer"] = { 3, 1, 2, 879 },
			["Shlouh|shekzeer"] = { 1, 3, 11, 646 },
			["Srtx|shekzeer"] = { 3, 1, 4, 860 },
			["Afrai|norushen"] = { 1, 2, 18, 740 },
			["Shockpowé|shekzeer"] = { 0, 3, -12, 910 },
			["Lemurians|garalon"] = { 0, 2, -2, 875 },
			["Twarlx|shekzeer"] = { 0, 2, -4, 466 },
			["Vercettixx|shekzeer"] = { 2, 0, 6, 624 },
			["Satåna|shekzeer"] = { 1, 0, 3, 662 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 3, 662 },
		},
		[2] = {
			["Holylax|garalon"] = { 24, 17, 11, 694 },
			["Lazinka|norushen"] = { 21, 17, 3, 646 },
			["Rbgme|norushen"] = { 19, 17, -4, 646 },
			["Screwedup|norushen"] = { 19, 17, -10, 646 },
			["Exhale|hoptallus"] = { 16, 14, -2, 714 },
			["Aramorth|mirage-raceway"] = { 18, 11, 13, 695 },
			["Skorpiys|norushen"] = { 9, 6, -1, 646 },
			["Screwella|firemaw"] = { 0, 7, 0, 646 },
			["Melatonin|everlook"] = { 3, 3, -5, 777 },
			["Longshen|everlook"] = { 0, 5, 0, 735 },
			["Doublecheese|shekzeer"] = { 4, 0, 92, 635 },
			["Frannkytv|shekzeer"] = { 0, 4, 0, 611 },
			["Helmetboy|shekzeer"] = { 4, 0, 77, 639 },
			["Srtdrippa|everlook"] = { 4, 0, 384, 620 },
			["Hekpo|norushen"] = { 0, 2, 0, 646 },
			["Inhale|hoptallus"] = { 0, 2, 0, 694 },
		},
	},
}

