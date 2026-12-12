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
	built = 1797098428,
	builtText = "2026-12-12 01:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 0, 4, -11, 6 },
			["Angrycubanx|shekzeer"] = { 2, 0, 6, 25 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 0, 4, -11, 6 },
			["Angrycubanx|shekzeer"] = { 2, 0, 6, 25 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 0, 4, -11, 6 },
			["Angrycubanx|shekzeer"] = { 2, 0, 6, 25 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Glove|garalon"] = { 4, 24, 88, 426 },
			["Nutellawarr|gehennas"] = { 4, 24, 88, 425 },
			["Frannkytv|shekzeer"] = { 0, 4, -11, 6 },
			["Angrycubanx|shekzeer"] = { 2, 0, 6, 25 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Glove|garalon"] = { 4, 24, 88, 426 },
			["Nutellawarr|gehennas"] = { 4, 24, 88, 425 },
			["Камбрес|flamegor"] = { 9, 12, 83, 1307 },
			["Ягаа|flamegor"] = { 9, 12, 83, 1307 },
			["Tastemydmg|shekzeer"] = { 4, 10, -33, 1338 },
			["Tyralíon|shekzeer"] = { 4, 10, -33, 1337 },
			["Missisclone|shekzeer"] = { 9, 4, 52, 1364 },
			["Bobbysta|auberdine"] = { 6, 6, 2, 1382 },
			["Commitment|shekzeer"] = { 9, 1, 62, 1153 },
			["Hapless|everlook"] = { 5, 4, 14, 1221 },
			["Ngmi|shekzeer"] = { 7, 2, -2, 1307 },
			["Plåýßøt|shekzeer"] = { 7, 2, -2, 1307 },
			["Sírpressheal|auberdine"] = { 5, 4, 23, 1221 },
			["Thepríest|mirage-raceway"] = { 5, 3, 29, 1240 },
			["Umbrás|auberdine"] = { 5, 3, 61, 1382 },
			["Cherryontop|shekzeer"] = { 4, 3, 39, 1307 },
			["Smashbangz|shekzeer"] = { 4, 3, 62, 1274 },
			["Bachna|shekzeer"] = { 2, 3, 16, 1366 },
			["Ineo|shekzeer"] = { 2, 3, -4, 1401 },
			["Bàdcát|auberdine"] = { 1, 3, -5, 1423 },
			["Frannkytv|shekzeer"] = { 0, 4, -11, 6 },
			["Huanita|shekzeer"] = { 2, 2, -1, 1358 },
			["Lemurians|garalon"] = { 1, 3, -4, 1430 },
			["Tackiella|shekzeer"] = { 2, 2, -1, 1358 },
			["Савона|flamegor"] = { 1, 3, -21, 1415 },
			["Betix|shekzeer"] = { 0, 3, -13, 1187 },
			["Plåýbøt|shekzeer"] = { 2, 1, -5, 1127 },
			["Ruzha|shekzeer"] = { 2, 1, -5, 1273 },
			["Angrycubanx|shekzeer"] = { 2, 0, 6, 25 },
			["Cavitonnee|everlook"] = { 2, 0, 11, 1209 },
			["Fatorbz|shekzeer"] = { 0, 2, -14, 1127 },
			["Fiftyzen|everlook"] = { 2, 0, 11, 1209 },
			["Gódx|shekzeer"] = { 1, 1, -3, 1288 },
			["Jrabbit|shekzeer"] = { 0, 2, -7, 1287 },
			["Karnex|shekzeer"] = { 1, 1, 0, 1127 },
			["Keyoo|shekzeer"] = { 1, 1, 9, 1192 },
			["Liajin|shekzeer"] = { 1, 1, 3, 1287 },
			["Mists|shekzeer"] = { 2, 0, 4, 1372 },
			["Tenex|norushen"] = { 0, 2, -2, 1188 },
			["Dahshi|shekzeer"] = { 0, 1, -3, 1127 },
			["Dogfight|shekzeer"] = { 1, 0, 18, 1127 },
			["Knouckouds|auberdine"] = { 0, 1, -8, 1226 },
			["Satåntrapbot|shekzeer"] = { 1, 0, 1, 1414 },
			["Vercettixx|shekzeer"] = { 1, 0, 3, 1414 },
			["Woodsboro|auberdine"] = { 0, 1, -8, 1227 },
			["Хишнык|flamegor"] = { 0, 1, 0, 1307 },
		},
	},
}

