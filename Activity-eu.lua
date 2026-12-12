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
	built = 1797102028,
	builtText = "2026-12-12 02:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 3, 3, -18, 5 },
			["Ivonsa|garalon"] = { 3, 3, -12, 5 },
			["Brazqrx|shekzeer"] = { 3, 2, 16, 44 },
			["Lemurians|garalon"] = { 2, 3, 9, 33 },
			["Sondrish|shekzeer"] = { 3, 2, 14, 34 },
			["Сенжермэн|flamegor"] = { 2, 3, 8, 33 },
			["Betix|shekzeer"] = { 0, 4, -12, 30 },
			["Bakomba|shekzeer"] = { 2, 0, 8, 37 },
			["Flárin|shekzeer"] = { 2, 0, 8, 36 },
			["Dkv|garalon"] = { 0, 1, -10, 9 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 3, 3, -18, 5 },
			["Ivonsa|garalon"] = { 3, 3, -12, 5 },
			["Brazqrx|shekzeer"] = { 3, 2, 16, 44 },
			["Lemurians|garalon"] = { 2, 3, 9, 33 },
			["Sondrish|shekzeer"] = { 3, 2, 14, 34 },
			["Сенжермэн|flamegor"] = { 2, 3, 8, 33 },
			["Betix|shekzeer"] = { 0, 4, -12, 30 },
			["Frannkytv|shekzeer"] = { 0, 4, -11, 66 },
			["Angrycubanx|shekzeer"] = { 2, 0, 6, 85 },
			["Bakomba|shekzeer"] = { 2, 0, 8, 37 },
			["Flárin|shekzeer"] = { 2, 0, 8, 36 },
			["Dkv|garalon"] = { 0, 1, -10, 9 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 3, 3, -18, 5 },
			["Ivonsa|garalon"] = { 3, 3, -12, 5 },
			["Brazqrx|shekzeer"] = { 3, 2, 16, 44 },
			["Lemurians|garalon"] = { 2, 3, 9, 33 },
			["Sondrish|shekzeer"] = { 3, 2, 14, 34 },
			["Сенжермэн|flamegor"] = { 2, 3, 8, 33 },
			["Betix|shekzeer"] = { 0, 4, -12, 30 },
			["Frannkytv|shekzeer"] = { 0, 4, -11, 66 },
			["Angrycubanx|shekzeer"] = { 2, 0, 6, 85 },
			["Bakomba|shekzeer"] = { 2, 0, 8, 37 },
			["Flárin|shekzeer"] = { 2, 0, 8, 36 },
			["Dkv|garalon"] = { 0, 1, -10, 9 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Glove|garalon"] = { 4, 24, 88, 486 },
			["Nutellawarr|gehennas"] = { 4, 24, 88, 485 },
			["Bozzclqwnx|shekzeer"] = { 3, 3, -18, 5 },
			["Ivonsa|garalon"] = { 3, 3, -12, 5 },
			["Brazqrx|shekzeer"] = { 3, 2, 16, 44 },
			["Lemurians|garalon"] = { 2, 3, 9, 33 },
			["Sondrish|shekzeer"] = { 3, 2, 14, 34 },
			["Сенжермэн|flamegor"] = { 2, 3, 8, 33 },
			["Betix|shekzeer"] = { 0, 4, -12, 30 },
			["Frannkytv|shekzeer"] = { 0, 4, -11, 66 },
			["Angrycubanx|shekzeer"] = { 2, 0, 6, 85 },
			["Bakomba|shekzeer"] = { 2, 0, 8, 37 },
			["Flárin|shekzeer"] = { 2, 0, 8, 36 },
			["Dkv|garalon"] = { 0, 1, -10, 9 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Glove|garalon"] = { 4, 24, 88, 486 },
			["Nutellawarr|gehennas"] = { 4, 24, 88, 485 },
			["Камбрес|flamegor"] = { 9, 12, 83, 1367 },
			["Ягаа|flamegor"] = { 9, 12, 83, 1367 },
			["Tastemydmg|shekzeer"] = { 4, 10, -33, 1398 },
			["Tyralíon|shekzeer"] = { 4, 10, -33, 1397 },
			["Missisclone|shekzeer"] = { 9, 4, 52, 1424 },
			["Commitment|shekzeer"] = { 9, 1, 62, 1213 },
			["Hapless|everlook"] = { 5, 4, 14, 1281 },
			["Ngmi|shekzeer"] = { 7, 2, -2, 1367 },
			["Plåýßøt|shekzeer"] = { 7, 2, -2, 1367 },
			["Sírpressheal|auberdine"] = { 5, 4, 23, 1281 },
			["Thepríest|mirage-raceway"] = { 5, 3, 29, 1300 },
			["Betix|shekzeer"] = { 0, 7, -25, 30 },
			["Cherryontop|shekzeer"] = { 4, 3, 39, 1367 },
			["Smashbangz|shekzeer"] = { 4, 3, 62, 1334 },
			["Bozzclqwnx|shekzeer"] = { 3, 3, -18, 5 },
			["Ivonsa|garalon"] = { 3, 3, -12, 5 },
			["Bachna|shekzeer"] = { 2, 3, 16, 1426 },
			["Brazqrx|shekzeer"] = { 3, 2, 16, 44 },
			["Lemurians|garalon"] = { 2, 3, 9, 33 },
			["Sondrish|shekzeer"] = { 3, 2, 14, 34 },
			["Сенжермэн|flamegor"] = { 2, 3, 8, 33 },
			["Frannkytv|shekzeer"] = { 0, 4, -11, 66 },
			["Huanita|shekzeer"] = { 2, 2, -1, 1418 },
			["Tackiella|shekzeer"] = { 2, 2, -1, 1418 },
			["Plåýbøt|shekzeer"] = { 2, 1, -5, 1187 },
			["Ruzha|shekzeer"] = { 2, 1, -5, 1333 },
			["Angrycubanx|shekzeer"] = { 2, 0, 6, 85 },
			["Bakomba|shekzeer"] = { 2, 0, 8, 37 },
			["Cavitonnee|everlook"] = { 2, 0, 11, 1269 },
			["Fatorbz|shekzeer"] = { 0, 2, -14, 1187 },
			["Fiftyzen|everlook"] = { 2, 0, 11, 1269 },
			["Flárin|shekzeer"] = { 2, 0, 8, 36 },
			["Gódx|shekzeer"] = { 1, 1, -3, 1348 },
			["Jrabbit|shekzeer"] = { 0, 2, -7, 1347 },
			["Karnex|shekzeer"] = { 1, 1, 0, 1187 },
			["Keyoo|shekzeer"] = { 1, 1, 9, 1252 },
			["Liajin|shekzeer"] = { 1, 1, 3, 1347 },
			["Mists|shekzeer"] = { 2, 0, 4, 1432 },
			["Tenex|norushen"] = { 0, 2, -2, 1248 },
			["Dahshi|shekzeer"] = { 0, 1, -3, 1187 },
			["Dkv|garalon"] = { 0, 1, -10, 9 },
			["Dogfight|shekzeer"] = { 1, 0, 18, 1187 },
			["Knouckouds|auberdine"] = { 0, 1, -8, 1286 },
			["Woodsboro|auberdine"] = { 0, 1, -8, 1287 },
			["Хишнык|flamegor"] = { 0, 1, 0, 1367 },
		},
	},
}

