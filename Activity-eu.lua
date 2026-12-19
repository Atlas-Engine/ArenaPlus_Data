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
	built = 1797710426,
	builtText = "2026-12-19 03:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Maestrø|shekzeer"] = { 4, 0, 28, 24 },
			["ßonnießlue|shekzeer"] = { 4, 0, 25, 26 },
			["Derxibro|shekzeer"] = { 0, 2, -21, 37 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Struviouse|hoptallus"] = { 5, 5, 76, 137 },
			["Maestrø|shekzeer"] = { 4, 0, 28, 24 },
			["ßonnießlue|shekzeer"] = { 4, 0, 25, 26 },
			["Derxibro|shekzeer"] = { 0, 2, -21, 37 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Struviouse|hoptallus"] = { 5, 5, 76, 137 },
			["Maestrø|shekzeer"] = { 4, 0, 28, 24 },
			["ßonnießlue|shekzeer"] = { 4, 0, 25, 26 },
			["Derxibro|shekzeer"] = { 0, 2, -21, 37 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Struviouse|hoptallus"] = { 5, 5, 76, 137 },
			["Maestrø|shekzeer"] = { 4, 0, 28, 24 },
			["ßonnießlue|shekzeer"] = { 4, 0, 25, 26 },
			["Angrycubanx|shekzeer"] = { 3, 0, 19, 396 },
			["Qwanya|shekzeer"] = { 3, 0, 19, 397 },
			["Savexx|shekzeer"] = { 0, 3, -20, 383 },
			["Sofear|everlook"] = { 0, 3, -20, 384 },
			["Derxibro|shekzeer"] = { 0, 2, -21, 37 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 13, 11, 3, 1120 },
			["Biggestegoeu|shekzeer"] = { 19, 4, -41, 1134 },
			["Challedge|garalon"] = { 8, 10, 25, 1284 },
			["Elimia|garalon"] = { 8, 10, 25, 1278 },
			["Lilrooster|shekzeer"] = { 9, 7, -11, 1291 },
			["Reginalds|shekzeer"] = { 3, 10, -16, 1275 },
			["Bozzclqwnx|shekzeer"] = { 7, 4, 21, 1275 },
			["Frannkytv|shekzeer"] = { 5, 5, 19, 1119 },
			["Struviouse|hoptallus"] = { 5, 5, 76, 137 },
			["Thepríest|mirage-raceway"] = { 5, 5, -23, 1310 },
			["Сэнжер|flamegor"] = { 3, 6, 2, 1276 },
			["Алыйсокол|flamegor"] = { 5, 2, 20, 1426 },
			["Дэрмейстер|flamegor"] = { 0, 6, -29, 1405 },
			["Allanaa|mirage-raceway"] = { 0, 5, 0, 1182 },
			["Deepfull|shekzeer"] = { 1, 3, 6, 1283 },
			["Maestrø|shekzeer"] = { 4, 0, 28, 24 },
			["Shlouh|shekzeer"] = { 1, 3, 11, 1246 },
			["ßonnießlue|shekzeer"] = { 4, 0, 25, 26 },
			["Afrai|norushen"] = { 1, 2, 18, 1340 },
			["Angrycubanx|shekzeer"] = { 3, 0, 19, 396 },
			["Qwanya|shekzeer"] = { 3, 0, 19, 397 },
			["Savexx|shekzeer"] = { 0, 3, -20, 383 },
			["Sofear|everlook"] = { 0, 3, -20, 384 },
			["Derxibro|shekzeer"] = { 0, 2, -21, 37 },
			["Twarlx|shekzeer"] = { 0, 2, -4, 1066 },
			["Vercettixx|shekzeer"] = { 2, 0, 6, 1224 },
			["Satåna|shekzeer"] = { 1, 0, 3, 1262 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 3, 1262 },
		},
		[2] = {
			["Holylax|garalon"] = { 24, 17, 11, 1295 },
			["Lazinka|norushen"] = { 21, 17, 3, 1246 },
			["Rbgme|norushen"] = { 19, 17, -4, 1246 },
			["Screwedup|norushen"] = { 19, 17, -10, 1246 },
			["Exhale|hoptallus"] = { 16, 14, -2, 1314 },
			["Aramorth|mirage-raceway"] = { 18, 11, 13, 1296 },
			["Skorpiys|norushen"] = { 9, 6, -1, 1246 },
			["Screwella|firemaw"] = { 0, 7, 0, 1246 },
			["Melatonin|everlook"] = { 3, 3, -5, 1377 },
			["Longshen|everlook"] = { 0, 5, 0, 1336 },
			["Doublecheese|shekzeer"] = { 4, 0, 92, 1235 },
			["Frannkytv|shekzeer"] = { 0, 4, 0, 1211 },
			["Helmetboy|shekzeer"] = { 4, 0, 77, 1239 },
			["Srtdrippa|everlook"] = { 4, 0, 384, 1220 },
			["Hekpo|norushen"] = { 0, 2, 0, 1246 },
			["Inhale|hoptallus"] = { 0, 2, 0, 1294 },
		},
	},
}

