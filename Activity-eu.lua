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
	built = 1797703227,
	builtText = "2026-12-19 01:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Struviouse|hoptallus"] = { 5, 5, 76, 17 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Struviouse|hoptallus"] = { 5, 5, 76, 17 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Struviouse|hoptallus"] = { 5, 5, 76, 17 },
			["Angrycubanx|shekzeer"] = { 3, 0, 19, 276 },
			["Qwanya|shekzeer"] = { 3, 0, 19, 277 },
			["Savexx|shekzeer"] = { 0, 3, -20, 263 },
			["Sofear|everlook"] = { 0, 3, -20, 264 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Struviouse|hoptallus"] = { 5, 5, 76, 17 },
			["Angrycubanx|shekzeer"] = { 3, 0, 19, 276 },
			["Qwanya|shekzeer"] = { 3, 0, 19, 277 },
			["Savexx|shekzeer"] = { 0, 3, -20, 263 },
			["Sofear|everlook"] = { 0, 3, -20, 264 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 13, 11, 3, 1000 },
			["Biggestegoeu|shekzeer"] = { 19, 4, -41, 1014 },
			["Challedge|garalon"] = { 8, 10, 25, 1164 },
			["Elimia|garalon"] = { 8, 10, 25, 1158 },
			["Lilrooster|shekzeer"] = { 9, 7, -11, 1171 },
			["Reginalds|shekzeer"] = { 3, 10, -16, 1155 },
			["Bozzclqwnx|shekzeer"] = { 7, 4, 21, 1155 },
			["Frannkytv|shekzeer"] = { 5, 5, 19, 999 },
			["Struviouse|hoptallus"] = { 5, 5, 76, 17 },
			["Thepríest|mirage-raceway"] = { 5, 5, -23, 1190 },
			["Сэнжер|flamegor"] = { 3, 6, 2, 1156 },
			["Алыйсокол|flamegor"] = { 5, 2, 20, 1306 },
			["Дэрмейстер|flamegor"] = { 0, 6, -29, 1285 },
			["Allanaa|mirage-raceway"] = { 0, 5, 0, 1062 },
			["Daddylloyd|garalon"] = { 0, 4, -10, 1320 },
			["Deepfull|shekzeer"] = { 1, 3, 6, 1163 },
			["Doublecheese|shekzeer"] = { 3, 1, 2, 1359 },
			["Shlouh|shekzeer"] = { 1, 3, 11, 1126 },
			["Srtx|shekzeer"] = { 3, 1, 4, 1340 },
			["Afrai|norushen"] = { 1, 2, 18, 1220 },
			["Angrycubanx|shekzeer"] = { 3, 0, 19, 276 },
			["Qwanya|shekzeer"] = { 3, 0, 19, 277 },
			["Savexx|shekzeer"] = { 0, 3, -20, 263 },
			["Shockpowé|shekzeer"] = { 0, 3, -12, 1390 },
			["Sofear|everlook"] = { 0, 3, -20, 264 },
			["Lemurians|garalon"] = { 0, 2, -2, 1355 },
			["Twarlx|shekzeer"] = { 0, 2, -4, 946 },
			["Vercettixx|shekzeer"] = { 2, 0, 6, 1104 },
			["Satåna|shekzeer"] = { 1, 0, 3, 1142 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 3, 1142 },
		},
		[2] = {
			["Holylax|garalon"] = { 24, 17, 11, 1175 },
			["Lazinka|norushen"] = { 21, 17, 3, 1126 },
			["Rbgme|norushen"] = { 19, 17, -4, 1126 },
			["Screwedup|norushen"] = { 19, 17, -10, 1126 },
			["Exhale|hoptallus"] = { 16, 14, -2, 1194 },
			["Aramorth|mirage-raceway"] = { 18, 11, 13, 1176 },
			["Skorpiys|norushen"] = { 9, 6, -1, 1126 },
			["Screwella|firemaw"] = { 0, 7, 0, 1126 },
			["Melatonin|everlook"] = { 3, 3, -5, 1257 },
			["Longshen|everlook"] = { 0, 5, 0, 1216 },
			["Doublecheese|shekzeer"] = { 4, 0, 92, 1115 },
			["Frannkytv|shekzeer"] = { 0, 4, 0, 1091 },
			["Helmetboy|shekzeer"] = { 4, 0, 77, 1119 },
			["Srtdrippa|everlook"] = { 4, 0, 384, 1100 },
			["Hekpo|norushen"] = { 0, 2, 0, 1126 },
			["Inhale|hoptallus"] = { 0, 2, 0, 1174 },
		},
	},
}

