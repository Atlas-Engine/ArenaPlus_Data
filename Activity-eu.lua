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
	built = 1797631225,
	builtText = "2026-12-18 05:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[2] = {
			["Aramorth|mirage-raceway"] = { 11, 6, 13, 15 },
			["Holylax|garalon"] = { 11, 6, 16, 16 },
			["Melatonin|everlook"] = { 3, 3, -5, 57 },
			["Longshen|everlook"] = { 0, 5, 0, 16 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 5, 5, 6, 106 },
			["Алыйсокол|flamegor"] = { 5, 2, 20, 106 },
			["Дэрмейстер|flamegor"] = { 0, 6, -29, 85 },
			["Biggestegoeu|shekzeer"] = { 4, 1, -18, 113 },
			["Daddylloyd|garalon"] = { 0, 4, -10, 120 },
			["Doublecheese|shekzeer"] = { 3, 1, 2, 159 },
			["Srtx|shekzeer"] = { 3, 1, 4, 140 },
			["Challedge|garalon"] = { 1, 1, 5, 106 },
			["Elimia|garalon"] = { 1, 1, 5, 106 },
			["Lemurians|garalon"] = { 0, 2, -2, 155 },
			["Thepríest|mirage-raceway"] = { 2, 0, 5, 100 },
			["Reginalds|shekzeer"] = { 0, 1, -4, 106 },
		},
		[2] = {
			["Holylax|garalon"] = { 22, 17, 5, 16 },
			["Exhale|hoptallus"] = { 14, 14, -8, 79 },
			["Aramorth|mirage-raceway"] = { 16, 11, 7, 15 },
			["Lazinka|norushen"] = { 11, 11, -10, 106 },
			["Rbgme|norushen"] = { 11, 11, -8, 106 },
			["Screwedup|norushen"] = { 11, 11, -13, 106 },
			["Skorpiys|norushen"] = { 6, 6, -11, 106 },
			["Melatonin|everlook"] = { 3, 3, -5, 57 },
			["Longshen|everlook"] = { 0, 5, 0, 16 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 5, 5, 6, 106 },
			["Алыйсокол|flamegor"] = { 5, 2, 20, 106 },
			["Дэрмейстер|flamegor"] = { 0, 6, -29, 85 },
			["Biggestegoeu|shekzeer"] = { 4, 1, -18, 113 },
			["Daddylloyd|garalon"] = { 0, 4, -10, 120 },
			["Doublecheese|shekzeer"] = { 3, 1, 2, 159 },
			["Srtx|shekzeer"] = { 3, 1, 4, 140 },
			["Shockpowé|shekzeer"] = { 0, 3, -12, 190 },
			["Challedge|garalon"] = { 1, 1, 5, 106 },
			["Elimia|garalon"] = { 1, 1, 5, 106 },
			["Lemurians|garalon"] = { 0, 2, -2, 155 },
			["Thepríest|mirage-raceway"] = { 2, 0, 5, 100 },
			["Reginalds|shekzeer"] = { 0, 1, -4, 106 },
		},
		[2] = {
			["Holylax|garalon"] = { 22, 17, 5, 16 },
			["Exhale|hoptallus"] = { 14, 14, -8, 79 },
			["Aramorth|mirage-raceway"] = { 16, 11, 7, 15 },
			["Lazinka|norushen"] = { 11, 11, -10, 106 },
			["Rbgme|norushen"] = { 11, 11, -8, 106 },
			["Screwedup|norushen"] = { 11, 11, -13, 106 },
			["Skorpiys|norushen"] = { 6, 6, -11, 106 },
			["Melatonin|everlook"] = { 3, 3, -5, 57 },
			["Longshen|everlook"] = { 0, 5, 0, 16 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 5, 5, 6, 106 },
			["Алыйсокол|flamegor"] = { 5, 2, 20, 106 },
			["Дэрмейстер|flamegor"] = { 0, 6, -29, 85 },
			["Biggestegoeu|shekzeer"] = { 4, 1, -18, 113 },
			["Daddylloyd|garalon"] = { 0, 4, -10, 120 },
			["Doublecheese|shekzeer"] = { 3, 1, 2, 159 },
			["Srtx|shekzeer"] = { 3, 1, 4, 140 },
			["Shockpowé|shekzeer"] = { 0, 3, -12, 190 },
			["Challedge|garalon"] = { 1, 1, 5, 106 },
			["Elimia|garalon"] = { 1, 1, 5, 106 },
			["Lemurians|garalon"] = { 0, 2, -2, 155 },
			["Thepríest|mirage-raceway"] = { 2, 0, 5, 100 },
			["Reginalds|shekzeer"] = { 0, 1, -4, 106 },
		},
		[2] = {
			["Holylax|garalon"] = { 22, 17, 5, 16 },
			["Exhale|hoptallus"] = { 14, 14, -8, 79 },
			["Aramorth|mirage-raceway"] = { 16, 11, 7, 15 },
			["Lazinka|norushen"] = { 11, 11, -10, 106 },
			["Rbgme|norushen"] = { 11, 11, -8, 106 },
			["Screwedup|norushen"] = { 11, 11, -13, 106 },
			["Skorpiys|norushen"] = { 6, 6, -11, 106 },
			["Melatonin|everlook"] = { 3, 3, -5, 57 },
			["Longshen|everlook"] = { 0, 5, 0, 16 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 20, 18, -40, 106 },
			["Doublecheese|shekzeer"] = { 9, 5, 0, 159 },
			["Biggestegoeu|shekzeer"] = { 8, 3, -33, 113 },
			["Karnex|shekzeer"] = { 7, 4, 24, 1366 },
			["Brazqrx|shekzeer"] = { 6, 4, 11, 1427 },
			["Blyatmanx|shekzeer"] = { 6, 3, 51, 1372 },
			["Doublebust|shekzeer"] = { 6, 3, 46, 1372 },
			["Rp|shekzeer"] = { 4, 3, 43, 1358 },
			["ßonnießlue|shekzeer"] = { 5, 2, -8, 1410 },
			["Алыйсокол|flamegor"] = { 5, 2, 20, 106 },
			["Дэрмейстер|flamegor"] = { 0, 6, -29, 85 },
			["Frannkytv|shekzeer"] = { 0, 5, -55, 1366 },
			["Outerspacé|shekzeer"] = { 1, 4, 21, 1338 },
			["Smashbangz|shekzeer"] = { 1, 4, 22, 1306 },
			["Daddylloyd|garalon"] = { 0, 4, -10, 120 },
			["Srtx|shekzeer"] = { 3, 1, 4, 140 },
			["Shockpowé|shekzeer"] = { 0, 3, -12, 190 },
			["Challedge|garalon"] = { 1, 1, 5, 106 },
			["Elimia|garalon"] = { 1, 1, 5, 106 },
			["Lemurians|garalon"] = { 0, 2, -2, 155 },
			["Thepríest|mirage-raceway"] = { 2, 0, 5, 100 },
			["Kream|shekzeer"] = { 1, 0, 5, 1186 },
			["Reginalds|shekzeer"] = { 0, 1, -4, 106 },
			["Tilirao|mirage-raceway"] = { 0, 1, 0, 1006 },
			["Zïpzïpzåpzåp|shekzeer"] = { 1, 0, 13, 1296 },
		},
		[2] = {
			["Holylax|garalon"] = { 22, 17, 5, 16 },
			["Exhale|hoptallus"] = { 14, 14, -8, 79 },
			["Aramorth|mirage-raceway"] = { 16, 11, 7, 15 },
			["Lazinka|norushen"] = { 11, 11, -10, 106 },
			["Rbgme|norushen"] = { 11, 11, -8, 106 },
			["Screwedup|norushen"] = { 11, 11, -13, 106 },
			["Skorpiys|norushen"] = { 6, 6, -11, 106 },
			["Melatonin|everlook"] = { 3, 3, -5, 57 },
			["Longshen|everlook"] = { 0, 5, 0, 16 },
		},
	},
}

