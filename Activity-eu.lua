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
	built = 1797087634,
	builtText = "2026-12-12 10:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Glove|garalon"] = { 4, 24, 88, 246 },
			["Nutellawarr|gehennas"] = { 4, 24, 88, 245 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Glove|garalon"] = { 4, 24, 88, 246 },
			["Nutellawarr|gehennas"] = { 4, 24, 88, 245 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Glove|garalon"] = { 4, 24, 88, 246 },
			["Nutellawarr|gehennas"] = { 4, 24, 88, 245 },
			["Камбрес|flamegor"] = { 13, 13, 133, 1128 },
			["Ягаа|flamegor"] = { 13, 13, 133, 1128 },
			["Tastemydmg|shekzeer"] = { 4, 10, -33, 1159 },
			["Tyralíon|shekzeer"] = { 4, 10, -33, 1157 },
			["Missisclone|shekzeer"] = { 9, 4, 52, 1184 },
			["Bobbysta|auberdine"] = { 6, 6, 2, 1202 },
			["Commitment|shekzeer"] = { 9, 1, 62, 973 },
			["Hapless|everlook"] = { 5, 4, 14, 1042 },
			["Lemurians|garalon"] = { 2, 7, -30, 1250 },
			["Ngmi|shekzeer"] = { 7, 2, -2, 1128 },
			["Plåýßøt|shekzeer"] = { 7, 2, -2, 1128 },
			["Seera|shekzeer"] = { 5, 4, 11, 1276 },
			["Sharral|norushen"] = { 5, 4, 9, 1280 },
			["Sírpressheal|auberdine"] = { 5, 4, 23, 1041 },
			["Ceendare|auberdine"] = { 0, 8, -10, 1310 },
			["Thepríest|mirage-raceway"] = { 5, 3, 29, 1060 },
			["Umbrás|auberdine"] = { 5, 3, 61, 1202 },
			["Прокнула|flamegor"] = { 8, 0, 29, 1308 },
			["Шаманнутая|flamegor"] = { 8, 0, 32, 1383 },
			["Cherryontop|shekzeer"] = { 4, 3, 39, 1128 },
			["Smashbangz|shekzeer"] = { 4, 3, 62, 1094 },
			["Bachna|shekzeer"] = { 2, 3, 16, 1187 },
			["Ineo|shekzeer"] = { 2, 3, -4, 1221 },
			["Angrycubanx|shekzeer"] = { 4, 0, 12, 1322 },
			["Bàdcát|auberdine"] = { 1, 3, -5, 1243 },
			["Huanita|shekzeer"] = { 2, 2, -1, 1178 },
			["Sangore|auberdine"] = { 0, 4, -11, 1308 },
			["Tackiella|shekzeer"] = { 2, 2, -1, 1178 },
			["Савона|flamegor"] = { 1, 3, -21, 1235 },
			["Хишнык|flamegor"] = { 2, 2, 20, 1128 },
			["Ябо|flamegor"] = { 2, 2, 20, 1308 },
			["Betix|shekzeer"] = { 0, 3, -13, 1007 },
			["Plåýbøt|shekzeer"] = { 2, 1, -5, 948 },
			["Qwanya|shekzeer"] = { 3, 0, 12, 1326 },
			["Ruzha|shekzeer"] = { 2, 1, -5, 1093 },
			["Cavitonnee|everlook"] = { 2, 0, 11, 1029 },
			["Fatorbz|shekzeer"] = { 0, 2, -14, 948 },
			["Fiftyzen|everlook"] = { 2, 0, 11, 1029 },
			["Gódx|shekzeer"] = { 1, 1, -3, 1108 },
			["Jrabbit|shekzeer"] = { 0, 2, -7, 1107 },
			["Karnex|shekzeer"] = { 1, 1, 0, 948 },
			["Keyoo|shekzeer"] = { 1, 1, 9, 1012 },
			["Liajin|shekzeer"] = { 1, 1, 3, 1107 },
			["Mists|shekzeer"] = { 2, 0, 4, 1192 },
			["Tenex|norushen"] = { 0, 2, -2, 1008 },
			["Bláckwarrior|shekzeer"] = { 1, 0, 3, 1308 },
			["Dahshi|shekzeer"] = { 0, 1, -3, 948 },
			["Dogfight|shekzeer"] = { 1, 0, 18, 948 },
			["Knouckouds|auberdine"] = { 0, 1, -8, 1046 },
			["Satåntrapbot|shekzeer"] = { 1, 0, 1, 1234 },
			["Vercettixx|shekzeer"] = { 1, 0, 3, 1234 },
			["Woodsboro|auberdine"] = { 0, 1, -8, 1047 },
		},
		[2] = {
			["Kream|shekzeer"] = { 0, 1, 0, 1308 },
		},
	},
}

