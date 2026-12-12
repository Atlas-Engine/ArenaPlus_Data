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
	built = 1797105624,
	builtText = "2026-12-12 03:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Kostez|shekzeer"] = { 5, 1, 27, 14 },
			["Thaladra|shekzeer"] = { 5, 1, 50, 15 },
			["Bozzclqwnx|shekzeer"] = { 1, 2, -12, 32 },
			["Ivonsa|garalon"] = { 1, 2, -10, 32 },
			["Orestis|norushen"] = { 0, 3, -13, 37 },
			["Tenex|norushen"] = { 0, 3, -17, 12 },
			["Bozzclqwn|everlook"] = { 0, 2, 0, 15 },
			["ßonnießlue|shekzeer"] = { 1, 0, 6, 54 },
			["Yhwatch|shekzeer"] = { 1, 0, 7, 52 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 4, 5, -30, 32 },
			["Ivonsa|garalon"] = { 4, 5, -22, 32 },
			["Kostez|shekzeer"] = { 5, 1, 27, 14 },
			["Thaladra|shekzeer"] = { 5, 1, 50, 15 },
			["Brazqrx|shekzeer"] = { 3, 2, 16, 104 },
			["Lemurians|garalon"] = { 2, 3, 9, 92 },
			["Sondrish|shekzeer"] = { 3, 2, 14, 94 },
			["Сенжермэн|flamegor"] = { 2, 3, 8, 92 },
			["Betix|shekzeer"] = { 0, 4, -12, 90 },
			["Frannkytv|shekzeer"] = { 0, 4, -11, 126 },
			["Orestis|norushen"] = { 0, 3, -13, 37 },
			["Tenex|norushen"] = { 0, 3, -17, 12 },
			["Angrycubanx|shekzeer"] = { 2, 0, 6, 145 },
			["Bakomba|shekzeer"] = { 2, 0, 8, 97 },
			["Bozzclqwn|everlook"] = { 0, 2, 0, 15 },
			["Flárin|shekzeer"] = { 2, 0, 8, 96 },
			["Dkv|garalon"] = { 0, 1, -10, 69 },
			["ßonnießlue|shekzeer"] = { 1, 0, 6, 54 },
			["Yhwatch|shekzeer"] = { 1, 0, 7, 52 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 4, 5, -30, 32 },
			["Ivonsa|garalon"] = { 4, 5, -22, 32 },
			["Kostez|shekzeer"] = { 5, 1, 27, 14 },
			["Thaladra|shekzeer"] = { 5, 1, 50, 15 },
			["Brazqrx|shekzeer"] = { 3, 2, 16, 104 },
			["Lemurians|garalon"] = { 2, 3, 9, 92 },
			["Sondrish|shekzeer"] = { 3, 2, 14, 94 },
			["Сенжермэн|flamegor"] = { 2, 3, 8, 92 },
			["Betix|shekzeer"] = { 0, 4, -12, 90 },
			["Frannkytv|shekzeer"] = { 0, 4, -11, 126 },
			["Orestis|norushen"] = { 0, 3, -13, 37 },
			["Tenex|norushen"] = { 0, 3, -17, 12 },
			["Angrycubanx|shekzeer"] = { 2, 0, 6, 145 },
			["Bakomba|shekzeer"] = { 2, 0, 8, 97 },
			["Bozzclqwn|everlook"] = { 0, 2, 0, 15 },
			["Flárin|shekzeer"] = { 2, 0, 8, 96 },
			["Dkv|garalon"] = { 0, 1, -10, 69 },
			["ßonnießlue|shekzeer"] = { 1, 0, 6, 54 },
			["Yhwatch|shekzeer"] = { 1, 0, 7, 52 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Glove|garalon"] = { 4, 24, 88, 546 },
			["Nutellawarr|gehennas"] = { 4, 24, 88, 544 },
			["Bozzclqwnx|shekzeer"] = { 4, 5, -30, 32 },
			["Ivonsa|garalon"] = { 4, 5, -22, 32 },
			["Kostez|shekzeer"] = { 5, 1, 27, 14 },
			["Thaladra|shekzeer"] = { 5, 1, 50, 15 },
			["Brazqrx|shekzeer"] = { 3, 2, 16, 104 },
			["Lemurians|garalon"] = { 2, 3, 9, 92 },
			["Sondrish|shekzeer"] = { 3, 2, 14, 94 },
			["Сенжермэн|flamegor"] = { 2, 3, 8, 92 },
			["Betix|shekzeer"] = { 0, 4, -12, 90 },
			["Frannkytv|shekzeer"] = { 0, 4, -11, 126 },
			["Orestis|norushen"] = { 0, 3, -13, 37 },
			["Tenex|norushen"] = { 0, 3, -17, 12 },
			["Angrycubanx|shekzeer"] = { 2, 0, 6, 145 },
			["Bakomba|shekzeer"] = { 2, 0, 8, 97 },
			["Bozzclqwn|everlook"] = { 0, 2, 0, 15 },
			["Flárin|shekzeer"] = { 2, 0, 8, 96 },
			["Dkv|garalon"] = { 0, 1, -10, 69 },
			["ßonnießlue|shekzeer"] = { 1, 0, 6, 54 },
			["Yhwatch|shekzeer"] = { 1, 0, 7, 52 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Glove|garalon"] = { 4, 24, 88, 546 },
			["Nutellawarr|gehennas"] = { 4, 24, 88, 544 },
			["Камбрес|flamegor"] = { 9, 12, 83, 1427 },
			["Ягаа|flamegor"] = { 9, 12, 83, 1427 },
			["Commitment|shekzeer"] = { 9, 1, 62, 1273 },
			["Bozzclqwnx|shekzeer"] = { 4, 5, -30, 32 },
			["Hapless|everlook"] = { 5, 4, 14, 1341 },
			["Ivonsa|garalon"] = { 4, 5, -22, 32 },
			["Ngmi|shekzeer"] = { 7, 2, -2, 1427 },
			["Plåýßøt|shekzeer"] = { 7, 2, -2, 1427 },
			["Sírpressheal|auberdine"] = { 5, 4, 23, 1341 },
			["Betix|shekzeer"] = { 0, 7, -25, 90 },
			["Cherryontop|shekzeer"] = { 4, 3, 39, 1427 },
			["Smashbangz|shekzeer"] = { 4, 3, 62, 1394 },
			["Kostez|shekzeer"] = { 5, 1, 27, 14 },
			["Thaladra|shekzeer"] = { 5, 1, 50, 15 },
			["Thepríest|mirage-raceway"] = { 4, 2, 26, 1360 },
			["Brazqrx|shekzeer"] = { 3, 2, 16, 104 },
			["Lemurians|garalon"] = { 2, 3, 9, 92 },
			["Sondrish|shekzeer"] = { 3, 2, 14, 94 },
			["Tenex|norushen"] = { 0, 5, -19, 12 },
			["Сенжермэн|flamegor"] = { 2, 3, 8, 92 },
			["Frannkytv|shekzeer"] = { 0, 4, -11, 126 },
			["Orestis|norushen"] = { 0, 3, -13, 37 },
			["Plåýbøt|shekzeer"] = { 2, 1, -5, 1247 },
			["Ruzha|shekzeer"] = { 2, 1, -5, 1393 },
			["Angrycubanx|shekzeer"] = { 2, 0, 6, 145 },
			["Bakomba|shekzeer"] = { 2, 0, 8, 97 },
			["Bozzclqwn|everlook"] = { 0, 2, 0, 15 },
			["Cavitonnee|everlook"] = { 2, 0, 11, 1329 },
			["Fatorbz|shekzeer"] = { 0, 2, -14, 1247 },
			["Fiftyzen|everlook"] = { 2, 0, 11, 1329 },
			["Flárin|shekzeer"] = { 2, 0, 8, 96 },
			["Gódx|shekzeer"] = { 1, 1, -3, 1408 },
			["Jrabbit|shekzeer"] = { 0, 2, -7, 1407 },
			["Karnex|shekzeer"] = { 1, 1, 0, 1247 },
			["Keyoo|shekzeer"] = { 1, 1, 9, 1312 },
			["Liajin|shekzeer"] = { 1, 1, 3, 1407 },
			["Dahshi|shekzeer"] = { 0, 1, -3, 1247 },
			["Dkv|garalon"] = { 0, 1, -10, 69 },
			["Dogfight|shekzeer"] = { 1, 0, 18, 1247 },
			["Knouckouds|auberdine"] = { 0, 1, -8, 1346 },
			["ßonnießlue|shekzeer"] = { 1, 0, 6, 54 },
			["Woodsboro|auberdine"] = { 0, 1, -8, 1347 },
			["Yhwatch|shekzeer"] = { 1, 0, 7, 52 },
			["Хишнык|flamegor"] = { 0, 1, 0, 1427 },
		},
	},
}

