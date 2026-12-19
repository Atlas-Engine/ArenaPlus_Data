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
	built = 1797652831,
	builtText = "2026-12-18 11:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 5, 5, 19, 159 },
			["Ivonsa|garalon"] = { 5, 5, 8, 160 },
			["Biggestegoeu|shekzeer"] = { 4, 0, 0, 174 },
			["Twarlx|shekzeer"] = { 0, 1, -2, 107 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 13, 11, 3, 160 },
			["Biggestegoeu|shekzeer"] = { 15, 3, -23, 174 },
			["Challedge|garalon"] = { 7, 9, 20, 324 },
			["Elimia|garalon"] = { 7, 9, 20, 318 },
			["Reginalds|shekzeer"] = { 3, 9, -12, 315 },
			["Bozzclqwnx|shekzeer"] = { 7, 4, 21, 315 },
			["Frannkytv|shekzeer"] = { 5, 5, 19, 159 },
			["Сэнжер|flamegor"] = { 3, 6, 2, 316 },
			["Thepríest|mirage-raceway"] = { 3, 5, -28, 350 },
			["Lilrooster|shekzeer"] = { 4, 2, -17, 331 },
			["Allanaa|mirage-raceway"] = { 0, 5, 0, 222 },
			["Deepfull|shekzeer"] = { 1, 3, 6, 323 },
			["Shlouh|shekzeer"] = { 1, 3, 11, 287 },
			["Twarlx|shekzeer"] = { 0, 2, -4, 107 },
			["Vercettixx|shekzeer"] = { 2, 0, 6, 264 },
			["Satåna|shekzeer"] = { 1, 0, 3, 302 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 3, 302 },
		},
		[2] = {
			["Lazinka|norushen"] = { 10, 6, 13, 287 },
			["Rbgme|norushen"] = { 8, 6, 4, 287 },
			["Screwedup|norushen"] = { 8, 6, 3, 287 },
			["Screwella|firemaw"] = { 0, 7, 0, 287 },
			["Doublecheese|shekzeer"] = { 4, 0, 92, 275 },
			["Frannkytv|shekzeer"] = { 0, 4, 0, 251 },
			["Helmetboy|shekzeer"] = { 4, 0, 77, 279 },
			["Srtdrippa|everlook"] = { 4, 0, 384, 260 },
			["Skorpiys|norushen"] = { 3, 0, 10, 287 },
			["Aramorth|mirage-raceway"] = { 2, 0, 6, 336 },
			["Exhale|hoptallus"] = { 2, 0, 6, 354 },
			["Hekpo|norushen"] = { 0, 2, 0, 287 },
			["Holylax|garalon"] = { 2, 0, 6, 335 },
			["Inhale|hoptallus"] = { 0, 2, 0, 334 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 13, 11, 3, 160 },
			["Biggestegoeu|shekzeer"] = { 19, 4, -41, 174 },
			["Challedge|garalon"] = { 8, 10, 25, 324 },
			["Elimia|garalon"] = { 8, 10, 25, 318 },
			["Lilrooster|shekzeer"] = { 9, 7, -11, 331 },
			["Reginalds|shekzeer"] = { 3, 10, -16, 315 },
			["Bozzclqwnx|shekzeer"] = { 7, 4, 21, 315 },
			["Frannkytv|shekzeer"] = { 5, 5, 19, 159 },
			["Thepríest|mirage-raceway"] = { 5, 5, -23, 350 },
			["Сэнжер|flamegor"] = { 3, 6, 2, 316 },
			["Алыйсокол|flamegor"] = { 5, 2, 20, 467 },
			["Дэрмейстер|flamegor"] = { 0, 6, -29, 445 },
			["Allanaa|mirage-raceway"] = { 0, 5, 0, 222 },
			["Daddylloyd|garalon"] = { 0, 4, -10, 481 },
			["Deepfull|shekzeer"] = { 1, 3, 6, 323 },
			["Doublecheese|shekzeer"] = { 3, 1, 2, 519 },
			["Shlouh|shekzeer"] = { 1, 3, 11, 287 },
			["Srtx|shekzeer"] = { 3, 1, 4, 500 },
			["Afrai|norushen"] = { 1, 2, 18, 380 },
			["Shockpowé|shekzeer"] = { 0, 3, -12, 550 },
			["Lemurians|garalon"] = { 0, 2, -2, 516 },
			["Twarlx|shekzeer"] = { 0, 2, -4, 107 },
			["Vercettixx|shekzeer"] = { 2, 0, 6, 264 },
			["Satåna|shekzeer"] = { 1, 0, 3, 302 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 3, 302 },
		},
		[2] = {
			["Holylax|garalon"] = { 24, 17, 11, 335 },
			["Lazinka|norushen"] = { 21, 17, 3, 287 },
			["Rbgme|norushen"] = { 19, 17, -4, 287 },
			["Screwedup|norushen"] = { 19, 17, -10, 287 },
			["Exhale|hoptallus"] = { 16, 14, -2, 354 },
			["Aramorth|mirage-raceway"] = { 18, 11, 13, 336 },
			["Skorpiys|norushen"] = { 9, 6, -1, 287 },
			["Screwella|firemaw"] = { 0, 7, 0, 287 },
			["Melatonin|everlook"] = { 3, 3, -5, 417 },
			["Longshen|everlook"] = { 0, 5, 0, 376 },
			["Doublecheese|shekzeer"] = { 4, 0, 92, 275 },
			["Frannkytv|shekzeer"] = { 0, 4, 0, 251 },
			["Helmetboy|shekzeer"] = { 4, 0, 77, 279 },
			["Srtdrippa|everlook"] = { 4, 0, 384, 260 },
			["Hekpo|norushen"] = { 0, 2, 0, 287 },
			["Inhale|hoptallus"] = { 0, 2, 0, 334 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 13, 11, 3, 160 },
			["Biggestegoeu|shekzeer"] = { 19, 4, -41, 174 },
			["Challedge|garalon"] = { 8, 10, 25, 324 },
			["Elimia|garalon"] = { 8, 10, 25, 318 },
			["Lilrooster|shekzeer"] = { 9, 7, -11, 331 },
			["Reginalds|shekzeer"] = { 3, 10, -16, 315 },
			["Bozzclqwnx|shekzeer"] = { 7, 4, 21, 315 },
			["Frannkytv|shekzeer"] = { 5, 5, 19, 159 },
			["Thepríest|mirage-raceway"] = { 5, 5, -23, 350 },
			["Сэнжер|flamegor"] = { 3, 6, 2, 316 },
			["Алыйсокол|flamegor"] = { 5, 2, 20, 467 },
			["Дэрмейстер|flamegor"] = { 0, 6, -29, 445 },
			["Allanaa|mirage-raceway"] = { 0, 5, 0, 222 },
			["Daddylloyd|garalon"] = { 0, 4, -10, 481 },
			["Deepfull|shekzeer"] = { 1, 3, 6, 323 },
			["Doublecheese|shekzeer"] = { 3, 1, 2, 519 },
			["Shlouh|shekzeer"] = { 1, 3, 11, 287 },
			["Srtx|shekzeer"] = { 3, 1, 4, 500 },
			["Afrai|norushen"] = { 1, 2, 18, 380 },
			["Shockpowé|shekzeer"] = { 0, 3, -12, 550 },
			["Lemurians|garalon"] = { 0, 2, -2, 516 },
			["Twarlx|shekzeer"] = { 0, 2, -4, 107 },
			["Vercettixx|shekzeer"] = { 2, 0, 6, 264 },
			["Satåna|shekzeer"] = { 1, 0, 3, 302 },
			["Tilirao|mirage-raceway"] = { 0, 1, 0, 1367 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 3, 302 },
		},
		[2] = {
			["Holylax|garalon"] = { 24, 17, 11, 335 },
			["Lazinka|norushen"] = { 21, 17, 3, 287 },
			["Rbgme|norushen"] = { 19, 17, -4, 287 },
			["Screwedup|norushen"] = { 19, 17, -10, 287 },
			["Exhale|hoptallus"] = { 16, 14, -2, 354 },
			["Aramorth|mirage-raceway"] = { 18, 11, 13, 336 },
			["Skorpiys|norushen"] = { 9, 6, -1, 287 },
			["Screwella|firemaw"] = { 0, 7, 0, 287 },
			["Melatonin|everlook"] = { 3, 3, -5, 417 },
			["Longshen|everlook"] = { 0, 5, 0, 376 },
			["Doublecheese|shekzeer"] = { 4, 0, 92, 275 },
			["Frannkytv|shekzeer"] = { 0, 4, 0, 251 },
			["Helmetboy|shekzeer"] = { 4, 0, 77, 279 },
			["Srtdrippa|everlook"] = { 4, 0, 384, 260 },
			["Hekpo|norushen"] = { 0, 2, 0, 287 },
			["Inhale|hoptallus"] = { 0, 2, 0, 334 },
		},
	},
}

