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
	built = 1797886822,
	builtText = "2026-12-21 04:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Chakrasan|shekzeer"] = { 4, 3, 48, 29 },
			["Jakamaestro|shekzeer"] = { 6, 1, 10, 46 },
			["ßonnießlue|shekzeer"] = { 6, 1, 0, 46 },
			["Rp|shekzeer"] = { 4, 2, 13, 60 },
			["Parkettaszeg|shekzeer"] = { 0, 4, -59, 46 },
			["Ròèls|shekzeer"] = { 0, 4, -69, 46 },
			["Savexx|shekzeer"] = { 3, 1, 39, 46 },
			["Seera|shekzeer"] = { 1, 3, 17, 23 },
			["Madapasaax|shekzeer"] = { 3, 0, 13, 46 },
			["Karnex|shekzeer"] = { 0, 2, -14, 46 },
			["Mythrugun|garalon"] = { 1, 0, 17, 46 },
			["Tsukuyommi|garalon"] = { 1, 0, 17, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Chakrasan|shekzeer"] = { 4, 3, 48, 29 },
			["Jakamaestro|shekzeer"] = { 6, 1, 10, 46 },
			["ßonnießlue|shekzeer"] = { 6, 1, 0, 46 },
			["Rp|shekzeer"] = { 4, 2, 13, 60 },
			["Savexx|shekzeer"] = { 3, 2, 35, 46 },
			["Parkettaszeg|shekzeer"] = { 0, 4, -59, 46 },
			["Ròèls|shekzeer"] = { 0, 4, -69, 46 },
			["Seera|shekzeer"] = { 1, 3, 17, 23 },
			["Struviouse|hoptallus"] = { 0, 4, 0, 99 },
			["Madapasaax|shekzeer"] = { 3, 0, 13, 46 },
			["Karnex|shekzeer"] = { 0, 2, -14, 46 },
			["Mythrugun|garalon"] = { 1, 0, 17, 46 },
			["Tsukuyommi|garalon"] = { 1, 0, 17, 46 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 3, 10, -6, 46 },
			["Madapasaax|shekzeer"] = { 11, 0, 52, 46 },
			["Chakrasan|shekzeer"] = { 4, 3, 48, 29 },
			["Jakamaestro|shekzeer"] = { 6, 1, 10, 46 },
			["ßonnießlue|shekzeer"] = { 6, 1, 0, 46 },
			["Rp|shekzeer"] = { 4, 2, 13, 60 },
			["Talbyfirst|shekzeer"] = { 0, 5, -22, 221 },
			["Derxibro|shekzeer"] = { 1, 3, -17, 205 },
			["Karnex|shekzeer"] = { 1, 3, -14, 46 },
			["Parkettaszeg|shekzeer"] = { 0, 4, -59, 46 },
			["Ròèls|shekzeer"] = { 0, 4, -69, 46 },
			["Seera|shekzeer"] = { 1, 3, 17, 23 },
			["Sofear|everlook"] = { 0, 4, -21, 226 },
			["Struviouse|hoptallus"] = { 0, 4, 0, 99 },
			["Taillung|shekzeer"] = { 4, 0, 21, 190 },
			["Goagil|shekzeer"] = { 1, 0, 10, 339 },
			["Madaurmada|shekzeer"] = { 1, 0, 1, 226 },
			["Mythrugun|garalon"] = { 1, 0, 17, 46 },
			["Tsukuyommi|garalon"] = { 1, 0, 17, 46 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 3, 10, -6, 46 },
			["Madapasaax|shekzeer"] = { 11, 0, 52, 46 },
			["Chakrasan|shekzeer"] = { 4, 3, 48, 29 },
			["Jakamaestro|shekzeer"] = { 6, 1, 10, 46 },
			["ßonnießlue|shekzeer"] = { 6, 1, 0, 46 },
			["Rp|shekzeer"] = { 4, 2, 13, 60 },
			["Talbyfirst|shekzeer"] = { 0, 5, -22, 221 },
			["Derxibro|shekzeer"] = { 1, 3, -17, 205 },
			["Karnex|shekzeer"] = { 1, 3, -14, 46 },
			["Parkettaszeg|shekzeer"] = { 0, 4, -59, 46 },
			["Ròèls|shekzeer"] = { 0, 4, -69, 46 },
			["Seera|shekzeer"] = { 1, 3, 17, 23 },
			["Sofear|everlook"] = { 0, 4, -21, 226 },
			["Struviouse|hoptallus"] = { 0, 4, 0, 99 },
			["Taillung|shekzeer"] = { 4, 0, 21, 190 },
			["Goagil|shekzeer"] = { 1, 0, 10, 339 },
			["Madaurmada|shekzeer"] = { 1, 0, 1, 226 },
			["Mythrugun|garalon"] = { 1, 0, 17, 46 },
			["Tsukuyommi|garalon"] = { 1, 0, 17, 46 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mythrugun|garalon"] = { 7, 7, 23, 46 },
			["Tsukuyommi|garalon"] = { 7, 7, 23, 46 },
			["Savexx|shekzeer"] = { 3, 10, -6, 46 },
			["Kream|shekzeer"] = { 5, 7, 12, 1306 },
			["Madapasaax|shekzeer"] = { 11, 0, 52, 46 },
			["ßonnießlue|shekzeer"] = { 9, 2, 3, 46 },
			["Lilrooster|shekzeer"] = { 3, 7, -38, 1265 },
			["Santanå|shekzeer"] = { 3, 7, 48, 1265 },
			["Commitment|shekzeer"] = { 2, 6, -31, 1387 },
			["Chakrasan|shekzeer"] = { 4, 3, 48, 29 },
			["Eirh|shekzeer"] = { 4, 3, 75, 1389 },
			["Icantrap|shekzeer"] = { 3, 4, 7, 1407 },
			["Jáakux|shekzeer"] = { 3, 4, -17, 1200 },
			["Jakamaestro|shekzeer"] = { 6, 1, 10, 46 },
			["Klasjohan|shekzeer"] = { 5, 2, 34, 1436 },
			["Thepríest|mirage-raceway"] = { 3, 4, -6, 1290 },
			["Backtobsns|norushen"] = { 6, 0, 142, 1306 },
			["Jeffkaplan|shekzeer"] = { 6, 0, 113, 1342 },
			["Rp|shekzeer"] = { 4, 2, 13, 60 },
			["Bozzclqwnx|shekzeer"] = { 3, 2, -3, 1427 },
			["Ivonsa|garalon"] = { 3, 2, 1, 1426 },
			["Madaurmada|shekzeer"] = { 3, 2, -17, 226 },
			["Rv|shekzeer"] = { 2, 3, 12, 1351 },
			["Talbyfirst|shekzeer"] = { 0, 5, -22, 221 },
			["Derxibro|shekzeer"] = { 1, 3, -17, 205 },
			["Gavno|shekzeer"] = { 4, 0, 4, 1182 },
			["Jakamoto|shekzeer"] = { 2, 2, -12, 1384 },
			["Karnex|shekzeer"] = { 1, 3, -14, 46 },
			["Parkettaszeg|shekzeer"] = { 0, 4, -59, 46 },
			["Ròèls|shekzeer"] = { 0, 4, -69, 46 },
			["Seera|shekzeer"] = { 1, 3, 17, 23 },
			["Sofear|everlook"] = { 0, 4, -21, 226 },
			["Struviouse|hoptallus"] = { 0, 4, 0, 99 },
			["Taillung|shekzeer"] = { 4, 0, 21, 190 },
			["Tilirao|mirage-raceway"] = { 0, 4, -21, 1306 },
			["Hayvanqt|shekzeer"] = { 1, 2, 10, 1324 },
			["Revenânt|shekzeer"] = { 0, 2, 0, 1306 },
			["Cuñadita|garalon"] = { 0, 1, -3, 1306 },
			["Goagil|shekzeer"] = { 1, 0, 10, 339 },
			["Ilir|everlook"] = { 0, 1, -13, 1306 },
			["Omglolno|shekzeer"] = { 0, 1, -13, 1436 },
			["Sînîster|shekzeer"] = { 0, 1, 0, 1306 },
			["Straviouse|hoptallus"] = { 0, 1, -14, 1424 },
		},
	},
}

