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
	built = 1796317227,
	builtText = "2026-12-03 12:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Qwanya|shekzeer"] = { 2, 0, 35, 55 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Angrycubanx|shekzeer"] = { 2, 0, 22, 77 },
			["Qwanya|shekzeer"] = { 2, 0, 35, 55 },
			["Yhwatch|shekzeer"] = { 0, 2, -31, 65 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Angrycubanx|shekzeer"] = { 2, 0, 22, 77 },
			["Qwanya|shekzeer"] = { 2, 0, 35, 55 },
			["Yhwatch|shekzeer"] = { 0, 2, -31, 65 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Angrycubanx|shekzeer"] = { 2, 0, 22, 77 },
			["Qwanya|shekzeer"] = { 2, 0, 35, 55 },
			["Yhwatch|shekzeer"] = { 0, 2, -31, 65 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Прокнула|flamegor"] = { 1, 20, 22, 1067 },
			["Шаманнутая|flamegor"] = { 1, 20, 23, 1247 },
			["Brazqrx|shekzeer"] = { 8, 8, -43, 1158 },
			["Ithildrin|mirage-raceway"] = { 10, 4, 19, 1247 },
			["Marlk|shekzeer"] = { 7, 7, -11, 1152 },
			["Froheostern|shekzeer"] = { 9, 2, 30, 1067 },
			["Sugarbear|shekzeer"] = { 9, 2, 138, 1067 },
			["Grumpyolbaby|shekzeer"] = { 8, 2, 36, 887 },
			["Huanita|shekzeer"] = { 5, 5, -12, 1247 },
			["Tackiella|shekzeer"] = { 5, 5, -12, 1247 },
			["Abdiwallahi|shekzeer"] = { 4, 5, 6, 1067 },
			["Enjoybro|shekzeer"] = { 5, 3, 35, 1251 },
			["Heyblinkin|shekzeer"] = { 3, 5, 21, 1026 },
			["Kream|shekzeer"] = { 2, 6, 14, 975 },
			["Rodnichek|shekzeer"] = { 6, 2, 50, 1347 },
			["Xpa|everlook"] = { 3, 5, -14, 1025 },
			["Markò|shekzeer"] = { 6, 1, 125, 1067 },
			["Ryuuman|shekzeer"] = { 2, 5, 10, 887 },
			["Sofear|everlook"] = { 4, 3, -1, 1296 },
			["Bakomba|shekzeer"] = { 5, 1, 20, 1279 },
			["Flárín|shekzeer"] = { 5, 1, 29, 1278 },
			["Cuckmycoocon|shekzeer"] = { 2, 2, 15, 1266 },
			["Triplepizza|shekzeer"] = { 2, 2, 8, 1265 },
			["Zok|shekzeer"] = { 3, 1, 14, 1299 },
			["Commitment|shekzeer"] = { 0, 3, -10, 1076 },
			["Mwaniel|auberdine"] = { 0, 3, -12, 1203 },
			["Rainbôwrider|shekzeer"] = { 2, 1, 22, 1168 },
			["Sumtinrother|shekzeer"] = { 2, 1, 22, 1167 },
			["Triplecheese|shekzeer"] = { 1, 2, 6, 1237 },
			["Wasabî|auberdine"] = { 0, 3, -12, 1203 },
			["Angrycubanx|shekzeer"] = { 2, 0, 22, 77 },
			["Hopedieslast|shekzeer"] = { 2, 0, 10, 887 },
			["Karnex|shekzeer"] = { 2, 0, 12, 1067 },
			["Qwanya|shekzeer"] = { 2, 0, 35, 55 },
			["Srtwhippa|everlook"] = { 2, 0, 16, 1199 },
			["ßlinkd|shekzeer"] = { 1, 1, -6, 1289 },
			["Tilirao|mirage-raceway"] = { 0, 2, -4, 1067 },
			["Vrct|shekzeer"] = { 2, 0, 5, 1158 },
			["Yhwatch|shekzeer"] = { 0, 2, -31, 65 },
			["Вполпинка|flamegor"] = { 0, 2, -24, 1067 },
		},
	},
}

