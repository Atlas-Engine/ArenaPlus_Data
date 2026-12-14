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
	built = 1797271222,
	builtText = "2026-12-14 01:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Betix|shekzeer"] = { 1, 3, 10, 59 },
			["Rodnichek|shekzeer"] = { 1, 3, 8, 47 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 12, 47 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Betix|shekzeer"] = { 1, 3, 10, 59 },
			["Brazqrx|shekzeer"] = { 3, 1, 0, 116 },
			["Rodnichek|shekzeer"] = { 1, 3, 8, 47 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 12, 47 },
			["Marlk|shekzeer"] = { 1, 1, -7, 104 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Betix|shekzeer"] = { 1, 3, 10, 59 },
			["Brazqrx|shekzeer"] = { 3, 1, 0, 116 },
			["Rodnichek|shekzeer"] = { 1, 3, 8, 47 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 12, 47 },
			["Madaurmada|shekzeer"] = { 2, 0, 8, 227 },
			["Marlk|shekzeer"] = { 1, 1, -7, 104 },
			["Mistone|shekzeer"] = { 0, 2, 0, 227 },
			["Mosskobold|shekzeer"] = { 0, 2, 0, 341 },
			["Yhwatch|shekzeer"] = { 2, 0, 6, 335 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Betix|shekzeer"] = { 1, 3, 10, 59 },
			["Brazqrx|shekzeer"] = { 3, 1, 0, 116 },
			["Rodnichek|shekzeer"] = { 1, 3, 8, 47 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 12, 47 },
			["Madaurmada|shekzeer"] = { 2, 0, 8, 227 },
			["Marlk|shekzeer"] = { 1, 1, -7, 104 },
			["Mistone|shekzeer"] = { 0, 2, 0, 227 },
			["Mosskobold|shekzeer"] = { 0, 2, 0, 341 },
			["Yhwatch|shekzeer"] = { 2, 0, 6, 335 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 21, 11, 34, 227 },
			["Brazqrx|shekzeer"] = { 20, 8, 77, 116 },
			["Doublecheese|shekzeer"] = { 13, 7, 48, 1269 },
			["Jakamaestro|shekzeer"] = { 10, 9, -29, 1030 },
			["Marlk|shekzeer"] = { 6, 9, -23, 104 },
			["Huanita|shekzeer"] = { 3, 11, -59, 1378 },
			["Tackiella|shekzeer"] = { 3, 11, -59, 1378 },
			["Ròèls|shekzeer"] = { 7, 6, 27, 1081 },
			["Cavitonnee|everlook"] = { 9, 2, 22, 1242 },
			["Fiftyzen|everlook"] = { 9, 2, 21, 1243 },
			["Mythrugun|garalon"] = { 3, 8, -31, 1207 },
			["Tsukuyommi|garalon"] = { 3, 8, -31, 1202 },
			["Cõmbustz|shekzeer"] = { 3, 7, -21, 1285 },
			["Rainbowrider|shekzeer"] = { 3, 7, -27, 1285 },
			["Tpriestlx|shekzeer"] = { 6, 4, 13, 1089 },
			["Yhwatch|shekzeer"] = { 8, 2, 19, 335 },
			["Mxx|shekzeer"] = { 3, 6, 14, 1082 },
			["Povjetarac|shekzeer"] = { 3, 6, 4, 947 },
			["Jakamoto|shekzeer"] = { 6, 2, 41, 1288 },
			["Choroba|mirage-raceway"] = { 3, 4, -5, 1416 },
			["Apologies|shekzeer"] = { 2, 4, -63, 947 },
			["Angrycubanx|shekzeer"] = { 2, 3, -8, 1228 },
			["Biggestegoeu|shekzeer"] = { 3, 2, 8, 1307 },
			["Bláckwarrior|shekzeer"] = { 2, 3, -13, 1127 },
			["Derxibro|shekzeer"] = { 5, 0, 27, 1430 },
			["Karnex|shekzeer"] = { 5, 0, 33, 1307 },
			["Betix|shekzeer"] = { 1, 3, 10, 59 },
			["Jakamstar|shekzeer"] = { 4, 0, 49, 1241 },
			["Luxzys|shekzeer"] = { 2, 2, -12, 1090 },
			["Rodnichek|shekzeer"] = { 1, 3, 8, 47 },
			["Srtx|shekzeer"] = { 1, 3, -6, 1306 },
			["Zok|shekzeer"] = { 1, 3, -22, 1288 },
			["Dardanët|mirage-raceway"] = { 3, 0, 33, 1127 },
			["Holyknightlx|shekzeer"] = { 1, 2, -16, 1195 },
			["Syncix|everlook"] = { 3, 0, 33, 1198 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 12, 47 },
			["Gitrdone|shekzeer"] = { 0, 2, -12, 1232 },
			["Holypal|shekzeer"] = { 0, 2, -26, 1107 },
			["Mistone|shekzeer"] = { 0, 2, 0, 227 },
			["Mosskobold|shekzeer"] = { 0, 2, 0, 341 },
			["Rainbowrïder|shekzeer"] = { 0, 2, -10, 1231 },
			["Rainbôwrider|shekzeer"] = { 0, 2, -12, 1260 },
			["Sumtinrother|shekzeer"] = { 0, 2, -12, 1260 },
			["Masdaza|everlook"] = { 0, 1, 0, 1307 },
			["Mists|shekzeer"] = { 1, 0, 6, 1127 },
			["Satåna|garalon"] = { 1, 0, 6, 1055 },
			["Satånaz|shekzeer"] = { 1, 0, 5, 1127 },
			["Snooty|shekzeer"] = { 0, 1, 0, 1276 },
			["Vrctx|shekzeer"] = { 1, 0, 6, 1061 },
		},
	},
}

