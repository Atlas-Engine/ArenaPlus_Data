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
	built = 1797634827,
	builtText = "2026-12-18 06:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Challedge|garalon"] = { 7, 9, 20, 24 },
			["Elimia|garalon"] = { 7, 9, 20, 18 },
			["Biggestegoeu|shekzeer"] = { 11, 3, -23, 3 },
			["Ivonsa|garalon"] = { 8, 4, 23, 14 },
			["Reginalds|shekzeer"] = { 3, 9, -12, 15 },
			["Bozzclqwnx|shekzeer"] = { 7, 4, 21, 15 },
			["Сэнжер|flamegor"] = { 3, 6, 2, 16 },
			["Thepríest|mirage-raceway"] = { 3, 5, -28, 50 },
			["Lilrooster|shekzeer"] = { 4, 2, -17, 31 },
			["Deepfull|shekzeer"] = { 1, 3, 6, 23 },
		},
		[2] = {
			["Aramorth|mirage-raceway"] = { 2, 0, 6, 36 },
			["Exhale|hoptallus"] = { 2, 0, 6, 54 },
			["Holylax|garalon"] = { 2, 0, 6, 35 },
			["Inhale|hoptallus"] = { 0, 2, 0, 34 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 15, 4, -41, 3 },
			["Challedge|garalon"] = { 8, 10, 25, 24 },
			["Elimia|garalon"] = { 8, 10, 25, 18 },
			["Lilrooster|shekzeer"] = { 9, 7, -11, 31 },
			["Reginalds|shekzeer"] = { 3, 10, -16, 15 },
			["Ivonsa|garalon"] = { 8, 4, 23, 14 },
			["Bozzclqwnx|shekzeer"] = { 7, 4, 21, 15 },
			["Thepríest|mirage-raceway"] = { 5, 5, -23, 50 },
			["Сэнжер|flamegor"] = { 3, 6, 2, 16 },
			["Алыйсокол|flamegor"] = { 5, 2, 20, 166 },
			["Дэрмейстер|flamegor"] = { 0, 6, -29, 145 },
			["Deepfull|shekzeer"] = { 1, 3, 6, 23 },
			["Afrai|norushen"] = { 1, 2, 18, 80 },
		},
		[2] = {
			["Holylax|garalon"] = { 24, 17, 11, 35 },
			["Exhale|hoptallus"] = { 16, 14, -2, 54 },
			["Aramorth|mirage-raceway"] = { 18, 11, 13, 36 },
			["Lazinka|norushen"] = { 11, 11, -10, 166 },
			["Rbgme|norushen"] = { 11, 11, -8, 166 },
			["Screwedup|norushen"] = { 11, 11, -13, 166 },
			["Skorpiys|norushen"] = { 6, 6, -11, 166 },
			["Melatonin|everlook"] = { 3, 3, -5, 117 },
			["Longshen|everlook"] = { 0, 5, 0, 76 },
			["Inhale|hoptallus"] = { 0, 2, 0, 34 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 15, 4, -41, 3 },
			["Challedge|garalon"] = { 8, 10, 25, 24 },
			["Elimia|garalon"] = { 8, 10, 25, 18 },
			["Lilrooster|shekzeer"] = { 9, 7, -11, 31 },
			["Reginalds|shekzeer"] = { 3, 10, -16, 15 },
			["Ivonsa|garalon"] = { 8, 4, 23, 14 },
			["Bozzclqwnx|shekzeer"] = { 7, 4, 21, 15 },
			["Thepríest|mirage-raceway"] = { 5, 5, -23, 50 },
			["Сэнжер|flamegor"] = { 3, 6, 2, 16 },
			["Алыйсокол|flamegor"] = { 5, 2, 20, 166 },
			["Дэрмейстер|flamegor"] = { 0, 6, -29, 145 },
			["Daddylloyd|garalon"] = { 0, 4, -10, 180 },
			["Deepfull|shekzeer"] = { 1, 3, 6, 23 },
			["Doublecheese|shekzeer"] = { 3, 1, 2, 219 },
			["Srtx|shekzeer"] = { 3, 1, 4, 200 },
			["Afrai|norushen"] = { 1, 2, 18, 80 },
			["Shockpowé|shekzeer"] = { 0, 3, -12, 250 },
			["Lemurians|garalon"] = { 0, 2, -2, 215 },
		},
		[2] = {
			["Holylax|garalon"] = { 24, 17, 11, 35 },
			["Exhale|hoptallus"] = { 16, 14, -2, 54 },
			["Aramorth|mirage-raceway"] = { 18, 11, 13, 36 },
			["Lazinka|norushen"] = { 11, 11, -10, 166 },
			["Rbgme|norushen"] = { 11, 11, -8, 166 },
			["Screwedup|norushen"] = { 11, 11, -13, 166 },
			["Skorpiys|norushen"] = { 6, 6, -11, 166 },
			["Melatonin|everlook"] = { 3, 3, -5, 117 },
			["Longshen|everlook"] = { 0, 5, 0, 76 },
			["Inhale|hoptallus"] = { 0, 2, 0, 34 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 15, 4, -41, 3 },
			["Challedge|garalon"] = { 8, 10, 25, 24 },
			["Elimia|garalon"] = { 8, 10, 25, 18 },
			["Lilrooster|shekzeer"] = { 9, 7, -11, 31 },
			["Reginalds|shekzeer"] = { 3, 10, -16, 15 },
			["Ivonsa|garalon"] = { 8, 4, 23, 14 },
			["Bozzclqwnx|shekzeer"] = { 7, 4, 21, 15 },
			["Thepríest|mirage-raceway"] = { 5, 5, -23, 50 },
			["Сэнжер|flamegor"] = { 3, 6, 2, 16 },
			["Алыйсокол|flamegor"] = { 5, 2, 20, 166 },
			["Дэрмейстер|flamegor"] = { 0, 6, -29, 145 },
			["Daddylloyd|garalon"] = { 0, 4, -10, 180 },
			["Deepfull|shekzeer"] = { 1, 3, 6, 23 },
			["Doublecheese|shekzeer"] = { 3, 1, 2, 219 },
			["Srtx|shekzeer"] = { 3, 1, 4, 200 },
			["Afrai|norushen"] = { 1, 2, 18, 80 },
			["Shockpowé|shekzeer"] = { 0, 3, -12, 250 },
			["Lemurians|garalon"] = { 0, 2, -2, 215 },
		},
		[2] = {
			["Holylax|garalon"] = { 24, 17, 11, 35 },
			["Exhale|hoptallus"] = { 16, 14, -2, 54 },
			["Aramorth|mirage-raceway"] = { 18, 11, 13, 36 },
			["Lazinka|norushen"] = { 11, 11, -10, 166 },
			["Rbgme|norushen"] = { 11, 11, -8, 166 },
			["Screwedup|norushen"] = { 11, 11, -13, 166 },
			["Skorpiys|norushen"] = { 6, 6, -11, 166 },
			["Melatonin|everlook"] = { 3, 3, -5, 117 },
			["Longshen|everlook"] = { 0, 5, 0, 76 },
			["Inhale|hoptallus"] = { 0, 2, 0, 34 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 24, 20, -57, 31 },
			["Biggestegoeu|shekzeer"] = { 19, 6, -56, 3 },
			["Challedge|garalon"] = { 8, 10, 25, 24 },
			["Elimia|garalon"] = { 8, 10, 25, 18 },
			["Reginalds|shekzeer"] = { 3, 10, -16, 15 },
			["Ivonsa|garalon"] = { 8, 4, 23, 14 },
			["Bozzclqwnx|shekzeer"] = { 7, 4, 21, 15 },
			["Karnex|shekzeer"] = { 7, 4, 24, 1426 },
			["Thepríest|mirage-raceway"] = { 5, 5, -23, 50 },
			["Blyatmanx|shekzeer"] = { 6, 3, 51, 1432 },
			["Doublebust|shekzeer"] = { 6, 3, 46, 1432 },
			["Сэнжер|flamegor"] = { 3, 6, 2, 16 },
			["Rp|shekzeer"] = { 4, 3, 43, 1418 },
			["Алыйсокол|flamegor"] = { 5, 2, 20, 166 },
			["Дэрмейстер|flamegor"] = { 0, 6, -29, 145 },
			["Smashbangz|shekzeer"] = { 1, 4, 22, 1366 },
			["Daddylloyd|garalon"] = { 0, 4, -10, 180 },
			["Deepfull|shekzeer"] = { 1, 3, 6, 23 },
			["Doublecheese|shekzeer"] = { 3, 1, 2, 219 },
			["Outerspacé|shekzeer"] = { 1, 3, 21, 1398 },
			["Srtx|shekzeer"] = { 3, 1, 4, 200 },
			["Afrai|norushen"] = { 1, 2, 18, 80 },
			["Shockpowé|shekzeer"] = { 0, 3, -12, 250 },
			["Frannkytv|shekzeer"] = { 0, 2, -17, 1426 },
			["Lemurians|garalon"] = { 0, 2, -2, 215 },
			["Kream|shekzeer"] = { 1, 0, 5, 1246 },
			["Tilirao|mirage-raceway"] = { 0, 1, 0, 1066 },
			["Zïpzïpzåpzåp|shekzeer"] = { 1, 0, 13, 1356 },
		},
		[2] = {
			["Holylax|garalon"] = { 24, 17, 11, 35 },
			["Exhale|hoptallus"] = { 16, 14, -2, 54 },
			["Aramorth|mirage-raceway"] = { 18, 11, 13, 36 },
			["Lazinka|norushen"] = { 11, 11, -10, 166 },
			["Rbgme|norushen"] = { 11, 11, -8, 166 },
			["Screwedup|norushen"] = { 11, 11, -13, 166 },
			["Skorpiys|norushen"] = { 6, 6, -11, 166 },
			["Melatonin|everlook"] = { 3, 3, -5, 117 },
			["Longshen|everlook"] = { 0, 5, 0, 76 },
			["Inhale|hoptallus"] = { 0, 2, 0, 34 },
		},
	},
}

