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
	built = 1797685222,
	builtText = "2026-12-19 08:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 5, 5, 19, 699 },
			["Ivonsa|garalon"] = { 5, 5, 8, 700 },
			["Biggestegoeu|shekzeer"] = { 4, 0, 0, 714 },
			["Twarlx|shekzeer"] = { 0, 1, -2, 646 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 13, 11, 3, 700 },
			["Biggestegoeu|shekzeer"] = { 19, 4, -41, 714 },
			["Challedge|garalon"] = { 8, 10, 25, 863 },
			["Elimia|garalon"] = { 8, 10, 25, 858 },
			["Lilrooster|shekzeer"] = { 9, 7, -11, 871 },
			["Reginalds|shekzeer"] = { 3, 10, -16, 855 },
			["Bozzclqwnx|shekzeer"] = { 7, 4, 21, 855 },
			["Frannkytv|shekzeer"] = { 5, 5, 19, 699 },
			["Thepríest|mirage-raceway"] = { 5, 5, -23, 890 },
			["Сэнжер|flamegor"] = { 3, 6, 2, 856 },
			["Алыйсокол|flamegor"] = { 5, 2, 20, 1006 },
			["Дэрмейстер|flamegor"] = { 0, 6, -29, 985 },
			["Allanaa|mirage-raceway"] = { 0, 5, 0, 762 },
			["Daddylloyd|garalon"] = { 0, 4, -10, 1020 },
			["Deepfull|shekzeer"] = { 1, 3, 6, 863 },
			["Doublecheese|shekzeer"] = { 3, 1, 2, 1059 },
			["Shlouh|shekzeer"] = { 1, 3, 11, 826 },
			["Srtx|shekzeer"] = { 3, 1, 4, 1040 },
			["Afrai|norushen"] = { 1, 2, 18, 920 },
			["Shockpowé|shekzeer"] = { 0, 3, -12, 1090 },
			["Lemurians|garalon"] = { 0, 2, -2, 1055 },
			["Twarlx|shekzeer"] = { 0, 2, -4, 646 },
			["Vercettixx|shekzeer"] = { 2, 0, 6, 804 },
			["Satåna|shekzeer"] = { 1, 0, 3, 842 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 3, 842 },
		},
		[2] = {
			["Holylax|garalon"] = { 24, 17, 11, 874 },
			["Lazinka|norushen"] = { 21, 17, 3, 826 },
			["Rbgme|norushen"] = { 19, 17, -4, 826 },
			["Screwedup|norushen"] = { 19, 17, -10, 826 },
			["Exhale|hoptallus"] = { 16, 14, -2, 894 },
			["Aramorth|mirage-raceway"] = { 18, 11, 13, 875 },
			["Skorpiys|norushen"] = { 9, 6, -1, 826 },
			["Screwella|firemaw"] = { 0, 7, 0, 826 },
			["Melatonin|everlook"] = { 3, 3, -5, 957 },
			["Longshen|everlook"] = { 0, 5, 0, 915 },
			["Doublecheese|shekzeer"] = { 4, 0, 92, 815 },
			["Frannkytv|shekzeer"] = { 0, 4, 0, 791 },
			["Helmetboy|shekzeer"] = { 4, 0, 77, 819 },
			["Srtdrippa|everlook"] = { 4, 0, 384, 800 },
			["Hekpo|norushen"] = { 0, 2, 0, 826 },
			["Inhale|hoptallus"] = { 0, 2, 0, 874 },
		},
	},
}

