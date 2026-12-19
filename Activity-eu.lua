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
	built = 1797692423,
	builtText = "2026-12-19 10:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Angrycubanx|shekzeer"] = { 3, 0, 19, 96 },
			["Qwanya|shekzeer"] = { 3, 0, 19, 97 },
			["Savexx|shekzeer"] = { 0, 3, -20, 83 },
			["Sofear|everlook"] = { 0, 3, -20, 84 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Angrycubanx|shekzeer"] = { 3, 0, 19, 96 },
			["Qwanya|shekzeer"] = { 3, 0, 19, 97 },
			["Savexx|shekzeer"] = { 0, 3, -20, 83 },
			["Sofear|everlook"] = { 0, 3, -20, 84 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Angrycubanx|shekzeer"] = { 3, 0, 19, 96 },
			["Qwanya|shekzeer"] = { 3, 0, 19, 97 },
			["Savexx|shekzeer"] = { 0, 3, -20, 83 },
			["Sofear|everlook"] = { 0, 3, -20, 84 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 13, 11, 3, 820 },
			["Biggestegoeu|shekzeer"] = { 19, 4, -41, 834 },
			["Challedge|garalon"] = { 8, 10, 25, 983 },
			["Elimia|garalon"] = { 8, 10, 25, 978 },
			["Lilrooster|shekzeer"] = { 9, 7, -11, 991 },
			["Reginalds|shekzeer"] = { 3, 10, -16, 975 },
			["Bozzclqwnx|shekzeer"] = { 7, 4, 21, 975 },
			["Frannkytv|shekzeer"] = { 5, 5, 19, 819 },
			["Thepríest|mirage-raceway"] = { 5, 5, -23, 1010 },
			["Сэнжер|flamegor"] = { 3, 6, 2, 976 },
			["Алыйсокол|flamegor"] = { 5, 2, 20, 1126 },
			["Дэрмейстер|flamegor"] = { 0, 6, -29, 1105 },
			["Allanaa|mirage-raceway"] = { 0, 5, 0, 882 },
			["Daddylloyd|garalon"] = { 0, 4, -10, 1140 },
			["Deepfull|shekzeer"] = { 1, 3, 6, 983 },
			["Doublecheese|shekzeer"] = { 3, 1, 2, 1179 },
			["Shlouh|shekzeer"] = { 1, 3, 11, 946 },
			["Srtx|shekzeer"] = { 3, 1, 4, 1160 },
			["Afrai|norushen"] = { 1, 2, 18, 1040 },
			["Angrycubanx|shekzeer"] = { 3, 0, 19, 96 },
			["Qwanya|shekzeer"] = { 3, 0, 19, 97 },
			["Savexx|shekzeer"] = { 0, 3, -20, 83 },
			["Shockpowé|shekzeer"] = { 0, 3, -12, 1210 },
			["Sofear|everlook"] = { 0, 3, -20, 84 },
			["Lemurians|garalon"] = { 0, 2, -2, 1175 },
			["Twarlx|shekzeer"] = { 0, 2, -4, 766 },
			["Vercettixx|shekzeer"] = { 2, 0, 6, 924 },
			["Satåna|shekzeer"] = { 1, 0, 3, 962 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 3, 962 },
		},
		[2] = {
			["Holylax|garalon"] = { 24, 17, 11, 994 },
			["Lazinka|norushen"] = { 21, 17, 3, 946 },
			["Rbgme|norushen"] = { 19, 17, -4, 946 },
			["Screwedup|norushen"] = { 19, 17, -10, 946 },
			["Exhale|hoptallus"] = { 16, 14, -2, 1014 },
			["Aramorth|mirage-raceway"] = { 18, 11, 13, 996 },
			["Skorpiys|norushen"] = { 9, 6, -1, 946 },
			["Screwella|firemaw"] = { 0, 7, 0, 946 },
			["Melatonin|everlook"] = { 3, 3, -5, 1077 },
			["Longshen|everlook"] = { 0, 5, 0, 1036 },
			["Doublecheese|shekzeer"] = { 4, 0, 92, 935 },
			["Frannkytv|shekzeer"] = { 0, 4, 0, 911 },
			["Helmetboy|shekzeer"] = { 4, 0, 77, 939 },
			["Srtdrippa|everlook"] = { 4, 0, 384, 920 },
			["Hekpo|norushen"] = { 0, 2, 0, 946 },
			["Inhale|hoptallus"] = { 0, 2, 0, 994 },
		},
	},
}

