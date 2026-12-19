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
	built = 1797681623,
	builtText = "2026-12-19 07:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 5, 5, 19, 639 },
			["Ivonsa|garalon"] = { 5, 5, 8, 640 },
			["Allanaa|mirage-raceway"] = { 0, 5, 0, 702 },
			["Biggestegoeu|shekzeer"] = { 4, 0, 0, 654 },
			["Twarlx|shekzeer"] = { 0, 1, -2, 586 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 13, 11, 3, 640 },
			["Biggestegoeu|shekzeer"] = { 19, 4, -41, 654 },
			["Challedge|garalon"] = { 8, 10, 25, 803 },
			["Elimia|garalon"] = { 8, 10, 25, 798 },
			["Lilrooster|shekzeer"] = { 9, 7, -11, 811 },
			["Reginalds|shekzeer"] = { 3, 10, -16, 795 },
			["Bozzclqwnx|shekzeer"] = { 7, 4, 21, 795 },
			["Frannkytv|shekzeer"] = { 5, 5, 19, 639 },
			["Thepríest|mirage-raceway"] = { 5, 5, -23, 830 },
			["Сэнжер|flamegor"] = { 3, 6, 2, 796 },
			["Алыйсокол|flamegor"] = { 5, 2, 20, 946 },
			["Дэрмейстер|flamegor"] = { 0, 6, -29, 925 },
			["Allanaa|mirage-raceway"] = { 0, 5, 0, 702 },
			["Daddylloyd|garalon"] = { 0, 4, -10, 960 },
			["Deepfull|shekzeer"] = { 1, 3, 6, 803 },
			["Doublecheese|shekzeer"] = { 3, 1, 2, 999 },
			["Shlouh|shekzeer"] = { 1, 3, 11, 766 },
			["Srtx|shekzeer"] = { 3, 1, 4, 980 },
			["Afrai|norushen"] = { 1, 2, 18, 860 },
			["Shockpowé|shekzeer"] = { 0, 3, -12, 1030 },
			["Lemurians|garalon"] = { 0, 2, -2, 995 },
			["Twarlx|shekzeer"] = { 0, 2, -4, 586 },
			["Vercettixx|shekzeer"] = { 2, 0, 6, 744 },
			["Satåna|shekzeer"] = { 1, 0, 3, 782 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 3, 782 },
		},
		[2] = {
			["Holylax|garalon"] = { 24, 17, 11, 814 },
			["Lazinka|norushen"] = { 21, 17, 3, 766 },
			["Rbgme|norushen"] = { 19, 17, -4, 766 },
			["Screwedup|norushen"] = { 19, 17, -10, 766 },
			["Exhale|hoptallus"] = { 16, 14, -2, 834 },
			["Aramorth|mirage-raceway"] = { 18, 11, 13, 816 },
			["Skorpiys|norushen"] = { 9, 6, -1, 766 },
			["Screwella|firemaw"] = { 0, 7, 0, 766 },
			["Melatonin|everlook"] = { 3, 3, -5, 897 },
			["Longshen|everlook"] = { 0, 5, 0, 856 },
			["Doublecheese|shekzeer"] = { 4, 0, 92, 755 },
			["Frannkytv|shekzeer"] = { 0, 4, 0, 731 },
			["Helmetboy|shekzeer"] = { 4, 0, 77, 759 },
			["Srtdrippa|everlook"] = { 4, 0, 384, 740 },
			["Hekpo|norushen"] = { 0, 2, 0, 766 },
			["Inhale|hoptallus"] = { 0, 2, 0, 814 },
		},
	},
}

