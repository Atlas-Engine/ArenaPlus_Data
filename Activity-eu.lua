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
	built = 1796252427,
	builtText = "2026-12-02 06:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Шаманнутая|flamegor"] = { 1, 20, 23, 167 },
			["Прокнула|flamegor"] = { 1, 16, 22, 167 },
			["Brazqrx|shekzeer"] = { 7, 7, -36, 78 },
			["Marlk|shekzeer"] = { 7, 7, -11, 72 },
			["Huanita|shekzeer"] = { 5, 5, -12, 167 },
			["Ithildrin|mirage-raceway"] = { 6, 4, -1, 167 },
			["Tackiella|shekzeer"] = { 5, 5, -12, 167 },
			["Grumpyolbaby|shekzeer"] = { 6, 2, 28, 167 },
			["Abdiwallahi|shekzeer"] = { 3, 2, 22, 167 },
			["Mwaniel|auberdine"] = { 0, 3, -12, 123 },
			["Rainbôwrider|shekzeer"] = { 2, 1, 22, 88 },
			["Sumtinrother|shekzeer"] = { 2, 1, 22, 87 },
			["Triplecheese|shekzeer"] = { 1, 2, 6, 157 },
			["Wasabî|auberdine"] = { 0, 3, -12, 123 },
			["Srtwhippa|everlook"] = { 2, 0, 16, 119 },
			["Vrct|shekzeer"] = { 2, 0, 5, 78 },
			["Enjoybro|shekzeer"] = { 1, 0, 16, 171 },
			["Sugarbear|shekzeer"] = { 0, 1, 0, 87 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Шаманнутая|flamegor"] = { 1, 20, 23, 167 },
			["Прокнула|flamegor"] = { 1, 16, 22, 167 },
			["Brazqrx|shekzeer"] = { 8, 8, -43, 78 },
			["Ithildrin|mirage-raceway"] = { 10, 4, 19, 167 },
			["Marlk|shekzeer"] = { 7, 7, -11, 72 },
			["Huanita|shekzeer"] = { 5, 5, -12, 167 },
			["Tackiella|shekzeer"] = { 5, 5, -12, 167 },
			["Enjoybro|shekzeer"] = { 5, 3, 35, 171 },
			["Grumpyolbaby|shekzeer"] = { 6, 2, 28, 167 },
			["Rodnichek|shekzeer"] = { 6, 2, 50, 267 },
			["Sofear|everlook"] = { 4, 3, -1, 216 },
			["Bakomba|shekzeer"] = { 5, 1, 20, 199 },
			["Flárín|shekzeer"] = { 5, 1, 29, 198 },
			["Abdiwallahi|shekzeer"] = { 3, 2, 22, 167 },
			["Cuckmycoocon|shekzeer"] = { 2, 2, 15, 186 },
			["Sugarbear|shekzeer"] = { 3, 1, 45, 87 },
			["Triplepizza|shekzeer"] = { 2, 2, 8, 185 },
			["Zok|shekzeer"] = { 3, 1, 14, 219 },
			["Froheostern|shekzeer"] = { 3, 0, 11, 337 },
			["Mwaniel|auberdine"] = { 0, 3, -12, 123 },
			["Rainbôwrider|shekzeer"] = { 2, 1, 22, 88 },
			["Sumtinrother|shekzeer"] = { 2, 1, 22, 87 },
			["Triplecheese|shekzeer"] = { 1, 2, 6, 157 },
			["Wasabî|auberdine"] = { 0, 3, -12, 123 },
			["Srtwhippa|everlook"] = { 2, 0, 16, 119 },
			["ßlinkd|shekzeer"] = { 1, 1, -6, 209 },
			["Vrct|shekzeer"] = { 2, 0, 5, 78 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Шаманнутая|flamegor"] = { 1, 20, 23, 167 },
			["Прокнула|flamegor"] = { 1, 16, 22, 167 },
			["Brazqrx|shekzeer"] = { 8, 8, -43, 78 },
			["Ithildrin|mirage-raceway"] = { 10, 4, 19, 167 },
			["Marlk|shekzeer"] = { 7, 7, -11, 72 },
			["Huanita|shekzeer"] = { 5, 5, -12, 167 },
			["Tackiella|shekzeer"] = { 5, 5, -12, 167 },
			["Enjoybro|shekzeer"] = { 5, 3, 35, 171 },
			["Grumpyolbaby|shekzeer"] = { 6, 2, 28, 167 },
			["Rodnichek|shekzeer"] = { 6, 2, 50, 267 },
			["Sofear|everlook"] = { 4, 3, -1, 216 },
			["Bakomba|shekzeer"] = { 5, 1, 20, 199 },
			["Flárín|shekzeer"] = { 5, 1, 29, 198 },
			["Abdiwallahi|shekzeer"] = { 3, 2, 22, 167 },
			["Cuckmycoocon|shekzeer"] = { 2, 2, 15, 186 },
			["Sugarbear|shekzeer"] = { 3, 1, 45, 87 },
			["Triplepizza|shekzeer"] = { 2, 2, 8, 185 },
			["Zok|shekzeer"] = { 3, 1, 14, 219 },
			["Froheostern|shekzeer"] = { 3, 0, 11, 337 },
			["Mwaniel|auberdine"] = { 0, 3, -12, 123 },
			["Rainbôwrider|shekzeer"] = { 2, 1, 22, 88 },
			["Sumtinrother|shekzeer"] = { 2, 1, 22, 87 },
			["Triplecheese|shekzeer"] = { 1, 2, 6, 157 },
			["Wasabî|auberdine"] = { 0, 3, -12, 123 },
			["Srtwhippa|everlook"] = { 2, 0, 16, 119 },
			["ßlinkd|shekzeer"] = { 1, 1, -6, 209 },
			["Vrct|shekzeer"] = { 2, 0, 5, 78 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Grumpyolbaby|shekzeer"] = { 20, 13, 72, 167 },
			["Ithildrin|mirage-raceway"] = { 14, 16, -22, 167 },
			["Шаманнутая|flamegor"] = { 1, 20, 23, 167 },
			["Abdiwallahi|shekzeer"] = { 11, 8, 151, 167 },
			["Прокнула|flamegor"] = { 1, 16, 22, 167 },
			["Brazqrx|shekzeer"] = { 8, 8, -43, 78 },
			["Marlk|shekzeer"] = { 7, 7, -11, 72 },
			["Savexx|shekzeer"] = { 4, 8, -36, 1317 },
			["Hopedieslast|shekzeer"] = { 6, 5, 30, 1247 },
			["Huanita|shekzeer"] = { 5, 5, -12, 167 },
			["Tackiella|shekzeer"] = { 5, 5, -12, 167 },
			["Enjoybro|shekzeer"] = { 5, 3, 35, 171 },
			["Rodnichek|shekzeer"] = { 6, 2, 50, 267 },
			["Sofear|everlook"] = { 4, 3, -1, 216 },
			["Bakomba|shekzeer"] = { 5, 1, 20, 199 },
			["Flárín|shekzeer"] = { 5, 1, 29, 198 },
			["ßonnießlue|shekzeer"] = { 6, 0, 18, 1427 },
			["Yhwatch|shekzeer"] = { 6, 0, 21, 1427 },
			["Cuckmycoocon|shekzeer"] = { 2, 2, 15, 186 },
			["Sugarbear|shekzeer"] = { 3, 1, 45, 87 },
			["Triplepizza|shekzeer"] = { 2, 2, 8, 185 },
			["Zok|shekzeer"] = { 3, 1, 14, 219 },
			["Froheostern|shekzeer"] = { 3, 0, 11, 337 },
			["Mwaniel|auberdine"] = { 0, 3, -12, 123 },
			["Rainbôwrider|shekzeer"] = { 2, 1, 22, 88 },
			["Sumtinrother|shekzeer"] = { 2, 1, 22, 87 },
			["Triplecheese|shekzeer"] = { 1, 2, 6, 157 },
			["Wasabî|auberdine"] = { 0, 3, -12, 123 },
			["Betix|shekzeer"] = { 0, 2, -10, 1427 },
			["Dopeboyxd|shekzeer"] = { 0, 2, 0, 1427 },
			["Idontflinch|garalon"] = { 2, 0, 19, 1427 },
			["Kream|shekzeer"] = { 1, 1, 7, 1300 },
			["Nohealingyou|shekzeer"] = { 0, 2, 0, 1427 },
			["Srtwhippa|everlook"] = { 2, 0, 16, 119 },
			["ßlinkd|shekzeer"] = { 1, 1, -6, 209 },
			["Tilirao|mirage-raceway"] = { 0, 2, -3, 1247 },
			["Vrct|shekzeer"] = { 2, 0, 5, 78 },
			["Madapasaax|shekzeer"] = { 1, 0, 5, 1427 },
			["Xuen|everlook"] = { 0, 1, -9, 1427 },
		},
	},
}

