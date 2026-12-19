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
	built = 1797706826,
	builtText = "2026-12-19 02:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Struviouse|hoptallus"] = { 5, 5, 76, 77 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Struviouse|hoptallus"] = { 5, 5, 76, 77 },
			["Angrycubanx|shekzeer"] = { 3, 0, 19, 336 },
			["Qwanya|shekzeer"] = { 3, 0, 19, 337 },
			["Savexx|shekzeer"] = { 0, 3, -20, 323 },
			["Sofear|everlook"] = { 0, 3, -20, 324 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Struviouse|hoptallus"] = { 5, 5, 76, 77 },
			["Angrycubanx|shekzeer"] = { 3, 0, 19, 336 },
			["Qwanya|shekzeer"] = { 3, 0, 19, 337 },
			["Savexx|shekzeer"] = { 0, 3, -20, 323 },
			["Sofear|everlook"] = { 0, 3, -20, 324 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 13, 11, 3, 1060 },
			["Biggestegoeu|shekzeer"] = { 19, 4, -41, 1074 },
			["Challedge|garalon"] = { 8, 10, 25, 1224 },
			["Elimia|garalon"] = { 8, 10, 25, 1218 },
			["Lilrooster|shekzeer"] = { 9, 7, -11, 1231 },
			["Reginalds|shekzeer"] = { 3, 10, -16, 1215 },
			["Bozzclqwnx|shekzeer"] = { 7, 4, 21, 1215 },
			["Frannkytv|shekzeer"] = { 5, 5, 19, 1059 },
			["Struviouse|hoptallus"] = { 5, 5, 76, 77 },
			["Thepríest|mirage-raceway"] = { 5, 5, -23, 1250 },
			["Сэнжер|flamegor"] = { 3, 6, 2, 1216 },
			["Алыйсокол|flamegor"] = { 5, 2, 20, 1366 },
			["Дэрмейстер|flamegor"] = { 0, 6, -29, 1345 },
			["Allanaa|mirage-raceway"] = { 0, 5, 0, 1122 },
			["Daddylloyd|garalon"] = { 0, 4, -10, 1380 },
			["Deepfull|shekzeer"] = { 1, 3, 6, 1223 },
			["Doublecheese|shekzeer"] = { 3, 1, 2, 1419 },
			["Shlouh|shekzeer"] = { 1, 3, 11, 1186 },
			["Srtx|shekzeer"] = { 3, 1, 4, 1400 },
			["Afrai|norushen"] = { 1, 2, 18, 1280 },
			["Angrycubanx|shekzeer"] = { 3, 0, 19, 336 },
			["Qwanya|shekzeer"] = { 3, 0, 19, 337 },
			["Savexx|shekzeer"] = { 0, 3, -20, 323 },
			["Sofear|everlook"] = { 0, 3, -20, 324 },
			["Lemurians|garalon"] = { 0, 2, -2, 1415 },
			["Twarlx|shekzeer"] = { 0, 2, -4, 1006 },
			["Vercettixx|shekzeer"] = { 2, 0, 6, 1164 },
			["Satåna|shekzeer"] = { 1, 0, 3, 1202 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 3, 1202 },
		},
		[2] = {
			["Holylax|garalon"] = { 24, 17, 11, 1235 },
			["Lazinka|norushen"] = { 21, 17, 3, 1186 },
			["Rbgme|norushen"] = { 19, 17, -4, 1186 },
			["Screwedup|norushen"] = { 19, 17, -10, 1186 },
			["Exhale|hoptallus"] = { 16, 14, -2, 1254 },
			["Aramorth|mirage-raceway"] = { 18, 11, 13, 1236 },
			["Skorpiys|norushen"] = { 9, 6, -1, 1186 },
			["Screwella|firemaw"] = { 0, 7, 0, 1186 },
			["Melatonin|everlook"] = { 3, 3, -5, 1317 },
			["Longshen|everlook"] = { 0, 5, 0, 1276 },
			["Doublecheese|shekzeer"] = { 4, 0, 92, 1175 },
			["Frannkytv|shekzeer"] = { 0, 4, 0, 1151 },
			["Helmetboy|shekzeer"] = { 4, 0, 77, 1179 },
			["Srtdrippa|everlook"] = { 4, 0, 384, 1160 },
			["Hekpo|norushen"] = { 0, 2, 0, 1186 },
			["Inhale|hoptallus"] = { 0, 2, 0, 1234 },
		},
	},
}

