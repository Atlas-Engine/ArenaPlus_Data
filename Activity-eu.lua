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
	built = 1797966022,
	builtText = "2026-12-22 02:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["ßonnießlue|shekzeer"] = { 23, 9, -13, 1123 },
			["Gavno|shekzeer"] = { 15, 8, -12, 1123 },
			["Jakamaestro|shekzeer"] = { 10, 11, -64, 1196 },
			["Madaurmada|shekzeer"] = { 4, 12, -68, 1006 },
			["Biggestegoeu|shekzeer"] = { 8, 5, -4, 1172 },
			["Chakrasan|shekzeer"] = { 4, 3, 48, 1349 },
			["Karnex|shekzeer"] = { 2, 5, -11, 1006 },
			["Mythrugun|garalon"] = { 4, 3, 29, 1275 },
			["Savexx|shekzeer"] = { 4, 3, 35, 1316 },
			["Tsukuyommi|garalon"] = { 4, 3, 29, 1279 },
			["Rp|shekzeer"] = { 4, 2, 13, 1380 },
			["Derxibro|shekzeer"] = { 2, 3, -2, 1112 },
			["Holyknightlx|shekzeer"] = { 3, 2, 21, 1160 },
			["Roels|shekzeer"] = { 3, 2, 13, 1160 },
			["Cavitonnee|everlook"] = { 2, 2, -14, 1255 },
			["Fiftyzen|everlook"] = { 2, 2, -14, 1253 },
			["Jakamoto|shekzeer"] = { 2, 2, 5, 1133 },
			["Parkettaszeg|shekzeer"] = { 0, 4, -59, 1366 },
			["Ròèls|shekzeer"] = { 0, 4, -69, 1366 },
			["Seera|shekzeer"] = { 1, 3, 17, 1343 },
			["Struviouse|hoptallus"] = { 0, 4, 0, 1419 },
			["Madapasaax|shekzeer"] = { 3, 0, 13, 1366 },
			["Straviouse|hoptallus"] = { 0, 2, -11, 1186 },
			["Pizzapizza|shekzeer"] = { 0, 1, -3, 1186 },
		},
	},
}

