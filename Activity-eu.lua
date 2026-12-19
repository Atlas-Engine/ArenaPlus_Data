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
	built = 1797678025,
	builtText = "2026-12-19 06:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 5, 7, -20, 580 },
			["Frannkytv|shekzeer"] = { 5, 5, 19, 579 },
			["Allanaa|mirage-raceway"] = { 0, 5, 0, 642 },
			["Biggestegoeu|shekzeer"] = { 4, 0, 0, 594 },
			["Shlouh|shekzeer"] = { 1, 3, 11, 706 },
			["Twarlx|shekzeer"] = { 0, 2, -4, 526 },
			["Vercettixx|shekzeer"] = { 2, 0, 6, 684 },
		},
		[2] = {
			["Lazinka|norushen"] = { 10, 6, 13, 706 },
			["Rbgme|norushen"] = { 8, 6, 4, 706 },
			["Screwedup|norushen"] = { 8, 6, 3, 706 },
			["Screwella|firemaw"] = { 0, 7, 0, 706 },
			["Doublecheese|shekzeer"] = { 4, 0, 92, 695 },
			["Frannkytv|shekzeer"] = { 0, 4, 0, 671 },
			["Helmetboy|shekzeer"] = { 4, 0, 77, 699 },
			["Srtdrippa|everlook"] = { 4, 0, 384, 680 },
			["Skorpiys|norushen"] = { 3, 0, 10, 706 },
			["Hekpo|norushen"] = { 0, 2, 0, 706 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 13, 11, 3, 580 },
			["Biggestegoeu|shekzeer"] = { 19, 4, -41, 594 },
			["Challedge|garalon"] = { 8, 10, 25, 744 },
			["Elimia|garalon"] = { 8, 10, 25, 738 },
			["Lilrooster|shekzeer"] = { 9, 7, -11, 751 },
			["Reginalds|shekzeer"] = { 3, 10, -16, 735 },
			["Bozzclqwnx|shekzeer"] = { 7, 4, 21, 735 },
			["Frannkytv|shekzeer"] = { 5, 5, 19, 579 },
			["Thepríest|mirage-raceway"] = { 5, 5, -23, 770 },
			["Сэнжер|flamegor"] = { 3, 6, 2, 736 },
			["Алыйсокол|flamegor"] = { 5, 2, 20, 886 },
			["Дэрмейстер|flamegor"] = { 0, 6, -29, 865 },
			["Allanaa|mirage-raceway"] = { 0, 5, 0, 642 },
			["Daddylloyd|garalon"] = { 0, 4, -10, 900 },
			["Deepfull|shekzeer"] = { 1, 3, 6, 743 },
			["Doublecheese|shekzeer"] = { 3, 1, 2, 939 },
			["Shlouh|shekzeer"] = { 1, 3, 11, 706 },
			["Srtx|shekzeer"] = { 3, 1, 4, 920 },
			["Afrai|norushen"] = { 1, 2, 18, 800 },
			["Shockpowé|shekzeer"] = { 0, 3, -12, 970 },
			["Lemurians|garalon"] = { 0, 2, -2, 935 },
			["Twarlx|shekzeer"] = { 0, 2, -4, 526 },
			["Vercettixx|shekzeer"] = { 2, 0, 6, 684 },
			["Satåna|shekzeer"] = { 1, 0, 3, 722 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 3, 722 },
		},
		[2] = {
			["Holylax|garalon"] = { 24, 17, 11, 755 },
			["Lazinka|norushen"] = { 21, 17, 3, 706 },
			["Rbgme|norushen"] = { 19, 17, -4, 706 },
			["Screwedup|norushen"] = { 19, 17, -10, 706 },
			["Exhale|hoptallus"] = { 16, 14, -2, 774 },
			["Aramorth|mirage-raceway"] = { 18, 11, 13, 756 },
			["Skorpiys|norushen"] = { 9, 6, -1, 706 },
			["Screwella|firemaw"] = { 0, 7, 0, 706 },
			["Melatonin|everlook"] = { 3, 3, -5, 837 },
			["Longshen|everlook"] = { 0, 5, 0, 796 },
			["Doublecheese|shekzeer"] = { 4, 0, 92, 695 },
			["Frannkytv|shekzeer"] = { 0, 4, 0, 671 },
			["Helmetboy|shekzeer"] = { 4, 0, 77, 699 },
			["Srtdrippa|everlook"] = { 4, 0, 384, 680 },
			["Hekpo|norushen"] = { 0, 2, 0, 706 },
			["Inhale|hoptallus"] = { 0, 2, 0, 754 },
		},
	},
}

