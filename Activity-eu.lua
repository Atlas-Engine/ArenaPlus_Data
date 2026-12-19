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
	built = 1797696027,
	builtText = "2026-12-19 11:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Angrycubanx|shekzeer"] = { 3, 0, 19, 156 },
			["Qwanya|shekzeer"] = { 3, 0, 19, 157 },
			["Savexx|shekzeer"] = { 0, 3, -20, 143 },
			["Sofear|everlook"] = { 0, 3, -20, 144 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Angrycubanx|shekzeer"] = { 3, 0, 19, 156 },
			["Qwanya|shekzeer"] = { 3, 0, 19, 157 },
			["Savexx|shekzeer"] = { 0, 3, -20, 143 },
			["Sofear|everlook"] = { 0, 3, -20, 144 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Angrycubanx|shekzeer"] = { 3, 0, 19, 156 },
			["Qwanya|shekzeer"] = { 3, 0, 19, 157 },
			["Savexx|shekzeer"] = { 0, 3, -20, 143 },
			["Sofear|everlook"] = { 0, 3, -20, 144 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 13, 11, 3, 880 },
			["Biggestegoeu|shekzeer"] = { 19, 4, -41, 894 },
			["Challedge|garalon"] = { 8, 10, 25, 1044 },
			["Elimia|garalon"] = { 8, 10, 25, 1038 },
			["Lilrooster|shekzeer"] = { 9, 7, -11, 1051 },
			["Reginalds|shekzeer"] = { 3, 10, -16, 1035 },
			["Bozzclqwnx|shekzeer"] = { 7, 4, 21, 1035 },
			["Frannkytv|shekzeer"] = { 5, 5, 19, 879 },
			["Thepríest|mirage-raceway"] = { 5, 5, -23, 1070 },
			["Сэнжер|flamegor"] = { 3, 6, 2, 1036 },
			["Алыйсокол|flamegor"] = { 5, 2, 20, 1186 },
			["Дэрмейстер|flamegor"] = { 0, 6, -29, 1165 },
			["Allanaa|mirage-raceway"] = { 0, 5, 0, 942 },
			["Daddylloyd|garalon"] = { 0, 4, -10, 1200 },
			["Deepfull|shekzeer"] = { 1, 3, 6, 1043 },
			["Doublecheese|shekzeer"] = { 3, 1, 2, 1239 },
			["Shlouh|shekzeer"] = { 1, 3, 11, 1006 },
			["Srtx|shekzeer"] = { 3, 1, 4, 1220 },
			["Afrai|norushen"] = { 1, 2, 18, 1100 },
			["Angrycubanx|shekzeer"] = { 3, 0, 19, 156 },
			["Qwanya|shekzeer"] = { 3, 0, 19, 157 },
			["Savexx|shekzeer"] = { 0, 3, -20, 143 },
			["Shockpowé|shekzeer"] = { 0, 3, -12, 1270 },
			["Sofear|everlook"] = { 0, 3, -20, 144 },
			["Lemurians|garalon"] = { 0, 2, -2, 1235 },
			["Twarlx|shekzeer"] = { 0, 2, -4, 826 },
			["Vercettixx|shekzeer"] = { 2, 0, 6, 984 },
			["Satåna|shekzeer"] = { 1, 0, 3, 1022 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 3, 1022 },
		},
		[2] = {
			["Holylax|garalon"] = { 24, 17, 11, 1055 },
			["Lazinka|norushen"] = { 21, 17, 3, 1006 },
			["Rbgme|norushen"] = { 19, 17, -4, 1006 },
			["Screwedup|norushen"] = { 19, 17, -10, 1006 },
			["Exhale|hoptallus"] = { 16, 14, -2, 1074 },
			["Aramorth|mirage-raceway"] = { 18, 11, 13, 1056 },
			["Skorpiys|norushen"] = { 9, 6, -1, 1006 },
			["Screwella|firemaw"] = { 0, 7, 0, 1006 },
			["Melatonin|everlook"] = { 3, 3, -5, 1137 },
			["Longshen|everlook"] = { 0, 5, 0, 1096 },
			["Doublecheese|shekzeer"] = { 4, 0, 92, 995 },
			["Frannkytv|shekzeer"] = { 0, 4, 0, 971 },
			["Helmetboy|shekzeer"] = { 4, 0, 77, 999 },
			["Srtdrippa|everlook"] = { 4, 0, 384, 980 },
			["Hekpo|norushen"] = { 0, 2, 0, 1006 },
			["Inhale|hoptallus"] = { 0, 2, 0, 1054 },
		},
	},
}

