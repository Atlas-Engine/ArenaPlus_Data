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
	built = 1797699625,
	builtText = "2026-12-19 12:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Angrycubanx|shekzeer"] = { 3, 0, 19, 216 },
			["Qwanya|shekzeer"] = { 3, 0, 19, 217 },
			["Savexx|shekzeer"] = { 0, 3, -20, 203 },
			["Sofear|everlook"] = { 0, 3, -20, 204 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Angrycubanx|shekzeer"] = { 3, 0, 19, 216 },
			["Qwanya|shekzeer"] = { 3, 0, 19, 217 },
			["Savexx|shekzeer"] = { 0, 3, -20, 203 },
			["Sofear|everlook"] = { 0, 3, -20, 204 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 13, 11, 3, 940 },
			["Biggestegoeu|shekzeer"] = { 19, 4, -41, 954 },
			["Challedge|garalon"] = { 8, 10, 25, 1104 },
			["Elimia|garalon"] = { 8, 10, 25, 1098 },
			["Lilrooster|shekzeer"] = { 9, 7, -11, 1111 },
			["Reginalds|shekzeer"] = { 3, 10, -16, 1095 },
			["Bozzclqwnx|shekzeer"] = { 7, 4, 21, 1095 },
			["Frannkytv|shekzeer"] = { 5, 5, 19, 939 },
			["Thepríest|mirage-raceway"] = { 5, 5, -23, 1130 },
			["Сэнжер|flamegor"] = { 3, 6, 2, 1096 },
			["Алыйсокол|flamegor"] = { 5, 2, 20, 1246 },
			["Дэрмейстер|flamegor"] = { 0, 6, -29, 1225 },
			["Allanaa|mirage-raceway"] = { 0, 5, 0, 1002 },
			["Daddylloyd|garalon"] = { 0, 4, -10, 1260 },
			["Deepfull|shekzeer"] = { 1, 3, 6, 1103 },
			["Doublecheese|shekzeer"] = { 3, 1, 2, 1299 },
			["Shlouh|shekzeer"] = { 1, 3, 11, 1066 },
			["Srtx|shekzeer"] = { 3, 1, 4, 1280 },
			["Afrai|norushen"] = { 1, 2, 18, 1160 },
			["Angrycubanx|shekzeer"] = { 3, 0, 19, 216 },
			["Qwanya|shekzeer"] = { 3, 0, 19, 217 },
			["Savexx|shekzeer"] = { 0, 3, -20, 203 },
			["Shockpowé|shekzeer"] = { 0, 3, -12, 1330 },
			["Sofear|everlook"] = { 0, 3, -20, 204 },
			["Lemurians|garalon"] = { 0, 2, -2, 1295 },
			["Twarlx|shekzeer"] = { 0, 2, -4, 886 },
			["Vercettixx|shekzeer"] = { 2, 0, 6, 1044 },
			["Satåna|shekzeer"] = { 1, 0, 3, 1082 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 3, 1082 },
		},
		[2] = {
			["Holylax|garalon"] = { 24, 17, 11, 1115 },
			["Lazinka|norushen"] = { 21, 17, 3, 1066 },
			["Rbgme|norushen"] = { 19, 17, -4, 1066 },
			["Screwedup|norushen"] = { 19, 17, -10, 1066 },
			["Exhale|hoptallus"] = { 16, 14, -2, 1134 },
			["Aramorth|mirage-raceway"] = { 18, 11, 13, 1116 },
			["Skorpiys|norushen"] = { 9, 6, -1, 1066 },
			["Screwella|firemaw"] = { 0, 7, 0, 1066 },
			["Melatonin|everlook"] = { 3, 3, -5, 1197 },
			["Longshen|everlook"] = { 0, 5, 0, 1156 },
			["Doublecheese|shekzeer"] = { 4, 0, 92, 1055 },
			["Frannkytv|shekzeer"] = { 0, 4, 0, 1031 },
			["Helmetboy|shekzeer"] = { 4, 0, 77, 1059 },
			["Srtdrippa|everlook"] = { 4, 0, 384, 1040 },
			["Hekpo|norushen"] = { 0, 2, 0, 1066 },
			["Inhale|hoptallus"] = { 0, 2, 0, 1114 },
		},
	},
}

