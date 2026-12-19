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
	built = 1797688838,
	builtText = "2026-12-19 09:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Angrycubanx|shekzeer"] = { 3, 0, 19, 36 },
			["Qwanya|shekzeer"] = { 3, 0, 19, 38 },
			["Savexx|shekzeer"] = { 0, 3, -20, 23 },
			["Sofear|everlook"] = { 0, 3, -20, 24 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Angrycubanx|shekzeer"] = { 3, 0, 19, 36 },
			["Qwanya|shekzeer"] = { 3, 0, 19, 38 },
			["Savexx|shekzeer"] = { 0, 3, -20, 23 },
			["Sofear|everlook"] = { 0, 3, -20, 24 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Angrycubanx|shekzeer"] = { 3, 0, 19, 36 },
			["Qwanya|shekzeer"] = { 3, 0, 19, 38 },
			["Savexx|shekzeer"] = { 0, 3, -20, 23 },
			["Sofear|everlook"] = { 0, 3, -20, 24 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Angrycubanx|shekzeer"] = { 3, 0, 19, 36 },
			["Qwanya|shekzeer"] = { 3, 0, 19, 38 },
			["Savexx|shekzeer"] = { 0, 3, -20, 23 },
			["Sofear|everlook"] = { 0, 3, -20, 24 },
			["Twarlx|shekzeer"] = { 0, 1, -2, 707 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 13, 11, 3, 760 },
			["Biggestegoeu|shekzeer"] = { 19, 4, -41, 774 },
			["Challedge|garalon"] = { 8, 10, 25, 924 },
			["Elimia|garalon"] = { 8, 10, 25, 918 },
			["Lilrooster|shekzeer"] = { 9, 7, -11, 931 },
			["Reginalds|shekzeer"] = { 3, 10, -16, 915 },
			["Bozzclqwnx|shekzeer"] = { 7, 4, 21, 915 },
			["Frannkytv|shekzeer"] = { 5, 5, 19, 759 },
			["Thepríest|mirage-raceway"] = { 5, 5, -23, 950 },
			["Сэнжер|flamegor"] = { 3, 6, 2, 916 },
			["Алыйсокол|flamegor"] = { 5, 2, 20, 1067 },
			["Дэрмейстер|flamegor"] = { 0, 6, -29, 1046 },
			["Allanaa|mirage-raceway"] = { 0, 5, 0, 822 },
			["Daddylloyd|garalon"] = { 0, 4, -10, 1081 },
			["Deepfull|shekzeer"] = { 1, 3, 6, 923 },
			["Doublecheese|shekzeer"] = { 3, 1, 2, 1119 },
			["Shlouh|shekzeer"] = { 1, 3, 11, 887 },
			["Srtx|shekzeer"] = { 3, 1, 4, 1100 },
			["Afrai|norushen"] = { 1, 2, 18, 980 },
			["Angrycubanx|shekzeer"] = { 3, 0, 19, 36 },
			["Qwanya|shekzeer"] = { 3, 0, 19, 38 },
			["Savexx|shekzeer"] = { 0, 3, -20, 23 },
			["Shockpowé|shekzeer"] = { 0, 3, -12, 1150 },
			["Sofear|everlook"] = { 0, 3, -20, 24 },
			["Lemurians|garalon"] = { 0, 2, -2, 1116 },
			["Twarlx|shekzeer"] = { 0, 2, -4, 707 },
			["Vercettixx|shekzeer"] = { 2, 0, 6, 864 },
			["Satåna|shekzeer"] = { 1, 0, 3, 902 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 3, 902 },
		},
		[2] = {
			["Holylax|garalon"] = { 24, 17, 11, 935 },
			["Lazinka|norushen"] = { 21, 17, 3, 887 },
			["Rbgme|norushen"] = { 19, 17, -4, 887 },
			["Screwedup|norushen"] = { 19, 17, -10, 887 },
			["Exhale|hoptallus"] = { 16, 14, -2, 955 },
			["Aramorth|mirage-raceway"] = { 18, 11, 13, 936 },
			["Skorpiys|norushen"] = { 9, 6, -1, 887 },
			["Screwella|firemaw"] = { 0, 7, 0, 887 },
			["Melatonin|everlook"] = { 3, 3, -5, 1017 },
			["Longshen|everlook"] = { 0, 5, 0, 976 },
			["Doublecheese|shekzeer"] = { 4, 0, 92, 875 },
			["Frannkytv|shekzeer"] = { 0, 4, 0, 851 },
			["Helmetboy|shekzeer"] = { 4, 0, 77, 879 },
			["Srtdrippa|everlook"] = { 4, 0, 384, 860 },
			["Hekpo|norushen"] = { 0, 2, 0, 887 },
			["Inhale|hoptallus"] = { 0, 2, 0, 934 },
		},
	},
}

