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
	built = 1797962421,
	builtText = "2026-12-22 01:00 PM",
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
			["ßonnießlue|shekzeer"] = { 23, 9, -13, 1063 },
			["Gavno|shekzeer"] = { 15, 8, -12, 1063 },
			["Jakamaestro|shekzeer"] = { 10, 11, -64, 1136 },
			["Madaurmada|shekzeer"] = { 4, 12, -68, 946 },
			["Biggestegoeu|shekzeer"] = { 8, 5, -4, 1112 },
			["Savexx|shekzeer"] = { 4, 4, 31, 1256 },
			["Chakrasan|shekzeer"] = { 4, 3, 48, 1289 },
			["Karnex|shekzeer"] = { 2, 5, -11, 946 },
			["Mythrugun|garalon"] = { 4, 3, 29, 1215 },
			["Tsukuyommi|garalon"] = { 4, 3, 29, 1219 },
			["Rp|shekzeer"] = { 4, 2, 13, 1320 },
			["Derxibro|shekzeer"] = { 2, 3, -2, 1052 },
			["Holyknightlx|shekzeer"] = { 3, 2, 21, 1100 },
			["Roels|shekzeer"] = { 3, 2, 13, 1100 },
			["Cavitonnee|everlook"] = { 2, 2, -14, 1195 },
			["Fiftyzen|everlook"] = { 2, 2, -14, 1193 },
			["Jakamoto|shekzeer"] = { 2, 2, 5, 1073 },
			["Parkettaszeg|shekzeer"] = { 0, 4, -59, 1306 },
			["Ròèls|shekzeer"] = { 0, 4, -69, 1306 },
			["Seera|shekzeer"] = { 1, 3, 17, 1283 },
			["Struviouse|hoptallus"] = { 0, 4, 0, 1359 },
			["Madapasaax|shekzeer"] = { 3, 0, 13, 1306 },
			["Straviouse|hoptallus"] = { 0, 2, -11, 1126 },
			["Pizzapizza|shekzeer"] = { 0, 1, -3, 1126 },
		},
	},
}

