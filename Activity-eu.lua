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
	built = 1796313624,
	builtText = "2026-12-03 11:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Angrycubanx|shekzeer"] = { 2, 0, 22, 17 },
			["Yhwatch|shekzeer"] = { 0, 2, -31, 5 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Angrycubanx|shekzeer"] = { 2, 0, 22, 17 },
			["Yhwatch|shekzeer"] = { 0, 2, -31, 5 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Angrycubanx|shekzeer"] = { 2, 0, 22, 17 },
			["Yhwatch|shekzeer"] = { 0, 2, -31, 5 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Angrycubanx|shekzeer"] = { 2, 0, 22, 17 },
			["Yhwatch|shekzeer"] = { 0, 2, -31, 5 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Прокнула|flamegor"] = { 1, 20, 22, 1007 },
			["Шаманнутая|flamegor"] = { 1, 20, 23, 1187 },
			["Brazqrx|shekzeer"] = { 8, 8, -43, 1098 },
			["Ithildrin|mirage-raceway"] = { 10, 4, 19, 1187 },
			["Marlk|shekzeer"] = { 7, 7, -11, 1092 },
			["Froheostern|shekzeer"] = { 9, 2, 30, 1007 },
			["Sugarbear|shekzeer"] = { 9, 2, 138, 1007 },
			["Grumpyolbaby|shekzeer"] = { 8, 2, 36, 827 },
			["Huanita|shekzeer"] = { 5, 5, -12, 1187 },
			["Tackiella|shekzeer"] = { 5, 5, -12, 1187 },
			["Abdiwallahi|shekzeer"] = { 4, 5, 6, 1007 },
			["Enjoybro|shekzeer"] = { 5, 3, 35, 1191 },
			["Heyblinkin|shekzeer"] = { 3, 5, 21, 966 },
			["Kream|shekzeer"] = { 2, 6, 14, 915 },
			["Rodnichek|shekzeer"] = { 6, 2, 50, 1287 },
			["Xpa|everlook"] = { 3, 5, -14, 965 },
			["Markò|shekzeer"] = { 6, 1, 125, 1007 },
			["Ryuuman|shekzeer"] = { 2, 5, 10, 827 },
			["Sofear|everlook"] = { 4, 3, -1, 1236 },
			["Bakomba|shekzeer"] = { 5, 1, 20, 1219 },
			["Flárín|shekzeer"] = { 5, 1, 29, 1218 },
			["Cuckmycoocon|shekzeer"] = { 2, 2, 15, 1206 },
			["Triplepizza|shekzeer"] = { 2, 2, 8, 1205 },
			["Zok|shekzeer"] = { 3, 1, 14, 1239 },
			["Commitment|shekzeer"] = { 0, 3, -10, 1016 },
			["Mwaniel|auberdine"] = { 0, 3, -12, 1143 },
			["Rainbôwrider|shekzeer"] = { 2, 1, 22, 1108 },
			["Sumtinrother|shekzeer"] = { 2, 1, 22, 1107 },
			["Triplecheese|shekzeer"] = { 1, 2, 6, 1177 },
			["Wasabî|auberdine"] = { 0, 3, -12, 1143 },
			["Angrycubanx|shekzeer"] = { 2, 0, 22, 17 },
			["Hopedieslast|shekzeer"] = { 2, 0, 10, 827 },
			["Karnex|shekzeer"] = { 2, 0, 12, 1007 },
			["Srtwhippa|everlook"] = { 2, 0, 16, 1139 },
			["ßlinkd|shekzeer"] = { 1, 1, -6, 1229 },
			["Tilirao|mirage-raceway"] = { 0, 2, -4, 1007 },
			["Vrct|shekzeer"] = { 2, 0, 5, 1098 },
			["Yhwatch|shekzeer"] = { 0, 2, -31, 5 },
			["Вполпинка|flamegor"] = { 0, 2, -24, 1007 },
		},
	},
}

