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
	built = 1797649223,
	builtText = "2026-12-18 10:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Twarlx|shekzeer"] = { 0, 1, -2, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 5, 5, 19, 99 },
			["Ivonsa|garalon"] = { 5, 5, 8, 100 },
			["Allanaa|mirage-raceway"] = { 0, 5, 0, 162 },
			["Biggestegoeu|shekzeer"] = { 4, 0, 0, 114 },
			["Twarlx|shekzeer"] = { 0, 1, -2, 46 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 13, 11, 3, 100 },
			["Biggestegoeu|shekzeer"] = { 15, 3, -23, 114 },
			["Challedge|garalon"] = { 7, 9, 20, 263 },
			["Elimia|garalon"] = { 7, 9, 20, 258 },
			["Reginalds|shekzeer"] = { 3, 9, -12, 255 },
			["Bozzclqwnx|shekzeer"] = { 7, 4, 21, 255 },
			["Frannkytv|shekzeer"] = { 5, 5, 19, 99 },
			["Сэнжер|flamegor"] = { 3, 6, 2, 256 },
			["Thepríest|mirage-raceway"] = { 3, 5, -28, 290 },
			["Lilrooster|shekzeer"] = { 4, 2, -17, 271 },
			["Allanaa|mirage-raceway"] = { 0, 5, 0, 162 },
			["Deepfull|shekzeer"] = { 1, 3, 6, 263 },
			["Shlouh|shekzeer"] = { 1, 3, 11, 226 },
			["Afrai|norushen"] = { 1, 2, 18, 320 },
			["Twarlx|shekzeer"] = { 0, 2, -4, 46 },
			["Vercettixx|shekzeer"] = { 2, 0, 6, 204 },
			["Satåna|shekzeer"] = { 1, 0, 3, 242 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 3, 242 },
		},
		[2] = {
			["Aramorth|mirage-raceway"] = { 13, 6, 19, 276 },
			["Holylax|garalon"] = { 13, 6, 22, 274 },
			["Lazinka|norushen"] = { 10, 6, 13, 226 },
			["Rbgme|norushen"] = { 8, 6, 4, 226 },
			["Screwedup|norushen"] = { 8, 6, 3, 226 },
			["Screwella|firemaw"] = { 0, 7, 0, 226 },
			["Melatonin|everlook"] = { 3, 3, -5, 357 },
			["Longshen|everlook"] = { 0, 5, 0, 316 },
			["Doublecheese|shekzeer"] = { 4, 0, 92, 215 },
			["Frannkytv|shekzeer"] = { 0, 4, 0, 191 },
			["Helmetboy|shekzeer"] = { 4, 0, 77, 219 },
			["Srtdrippa|everlook"] = { 4, 0, 384, 200 },
			["Skorpiys|norushen"] = { 3, 0, 10, 226 },
			["Exhale|hoptallus"] = { 2, 0, 6, 294 },
			["Hekpo|norushen"] = { 0, 2, 0, 226 },
			["Inhale|hoptallus"] = { 0, 2, 0, 274 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 13, 11, 3, 100 },
			["Biggestegoeu|shekzeer"] = { 19, 4, -41, 114 },
			["Challedge|garalon"] = { 8, 10, 25, 263 },
			["Elimia|garalon"] = { 8, 10, 25, 258 },
			["Lilrooster|shekzeer"] = { 9, 7, -11, 271 },
			["Reginalds|shekzeer"] = { 3, 10, -16, 255 },
			["Bozzclqwnx|shekzeer"] = { 7, 4, 21, 255 },
			["Frannkytv|shekzeer"] = { 5, 5, 19, 99 },
			["Thepríest|mirage-raceway"] = { 5, 5, -23, 290 },
			["Сэнжер|flamegor"] = { 3, 6, 2, 256 },
			["Алыйсокол|flamegor"] = { 5, 2, 20, 406 },
			["Дэрмейстер|flamegor"] = { 0, 6, -29, 385 },
			["Allanaa|mirage-raceway"] = { 0, 5, 0, 162 },
			["Daddylloyd|garalon"] = { 0, 4, -10, 420 },
			["Deepfull|shekzeer"] = { 1, 3, 6, 263 },
			["Doublecheese|shekzeer"] = { 3, 1, 2, 459 },
			["Shlouh|shekzeer"] = { 1, 3, 11, 226 },
			["Srtx|shekzeer"] = { 3, 1, 4, 440 },
			["Afrai|norushen"] = { 1, 2, 18, 320 },
			["Shockpowé|shekzeer"] = { 0, 3, -12, 490 },
			["Lemurians|garalon"] = { 0, 2, -2, 455 },
			["Twarlx|shekzeer"] = { 0, 2, -4, 46 },
			["Vercettixx|shekzeer"] = { 2, 0, 6, 204 },
			["Satåna|shekzeer"] = { 1, 0, 3, 242 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 3, 242 },
		},
		[2] = {
			["Holylax|garalon"] = { 24, 17, 11, 274 },
			["Lazinka|norushen"] = { 21, 17, 3, 226 },
			["Rbgme|norushen"] = { 19, 17, -4, 226 },
			["Screwedup|norushen"] = { 19, 17, -10, 226 },
			["Exhale|hoptallus"] = { 16, 14, -2, 294 },
			["Aramorth|mirage-raceway"] = { 18, 11, 13, 276 },
			["Skorpiys|norushen"] = { 9, 6, -1, 226 },
			["Screwella|firemaw"] = { 0, 7, 0, 226 },
			["Melatonin|everlook"] = { 3, 3, -5, 357 },
			["Longshen|everlook"] = { 0, 5, 0, 316 },
			["Doublecheese|shekzeer"] = { 4, 0, 92, 215 },
			["Frannkytv|shekzeer"] = { 0, 4, 0, 191 },
			["Helmetboy|shekzeer"] = { 4, 0, 77, 219 },
			["Srtdrippa|everlook"] = { 4, 0, 384, 200 },
			["Hekpo|norushen"] = { 0, 2, 0, 226 },
			["Inhale|hoptallus"] = { 0, 2, 0, 274 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 13, 11, 3, 100 },
			["Biggestegoeu|shekzeer"] = { 19, 4, -41, 114 },
			["Challedge|garalon"] = { 8, 10, 25, 263 },
			["Elimia|garalon"] = { 8, 10, 25, 258 },
			["Lilrooster|shekzeer"] = { 9, 7, -11, 271 },
			["Reginalds|shekzeer"] = { 3, 10, -16, 255 },
			["Bozzclqwnx|shekzeer"] = { 7, 4, 21, 255 },
			["Frannkytv|shekzeer"] = { 5, 5, 19, 99 },
			["Thepríest|mirage-raceway"] = { 5, 5, -23, 290 },
			["Сэнжер|flamegor"] = { 3, 6, 2, 256 },
			["Алыйсокол|flamegor"] = { 5, 2, 20, 406 },
			["Дэрмейстер|flamegor"] = { 0, 6, -29, 385 },
			["Allanaa|mirage-raceway"] = { 0, 5, 0, 162 },
			["Daddylloyd|garalon"] = { 0, 4, -10, 420 },
			["Deepfull|shekzeer"] = { 1, 3, 6, 263 },
			["Doublecheese|shekzeer"] = { 3, 1, 2, 459 },
			["Shlouh|shekzeer"] = { 1, 3, 11, 226 },
			["Srtx|shekzeer"] = { 3, 1, 4, 440 },
			["Afrai|norushen"] = { 1, 2, 18, 320 },
			["Shockpowé|shekzeer"] = { 0, 3, -12, 490 },
			["Lemurians|garalon"] = { 0, 2, -2, 455 },
			["Twarlx|shekzeer"] = { 0, 2, -4, 46 },
			["Vercettixx|shekzeer"] = { 2, 0, 6, 204 },
			["Satåna|shekzeer"] = { 1, 0, 3, 242 },
			["Tilirao|mirage-raceway"] = { 0, 1, 0, 1306 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 3, 242 },
		},
		[2] = {
			["Holylax|garalon"] = { 24, 17, 11, 274 },
			["Lazinka|norushen"] = { 21, 17, 3, 226 },
			["Rbgme|norushen"] = { 19, 17, -4, 226 },
			["Screwedup|norushen"] = { 19, 17, -10, 226 },
			["Exhale|hoptallus"] = { 16, 14, -2, 294 },
			["Aramorth|mirage-raceway"] = { 18, 11, 13, 276 },
			["Skorpiys|norushen"] = { 9, 6, -1, 226 },
			["Screwella|firemaw"] = { 0, 7, 0, 226 },
			["Melatonin|everlook"] = { 3, 3, -5, 357 },
			["Longshen|everlook"] = { 0, 5, 0, 316 },
			["Doublecheese|shekzeer"] = { 4, 0, 92, 215 },
			["Frannkytv|shekzeer"] = { 0, 4, 0, 191 },
			["Helmetboy|shekzeer"] = { 4, 0, 77, 219 },
			["Srtdrippa|everlook"] = { 4, 0, 384, 200 },
			["Hekpo|norushen"] = { 0, 2, 0, 226 },
			["Inhale|hoptallus"] = { 0, 2, 0, 274 },
		},
	},
}

