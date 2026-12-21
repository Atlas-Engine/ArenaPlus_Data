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
	built = 1797890422,
	builtText = "2026-12-21 05:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Mythrugun|garalon"] = { 3, 3, 12, 15 },
			["Tsukuyommi|garalon"] = { 3, 3, 12, 19 },
			["Savexx|shekzeer"] = { 1, 2, -4, 56 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Chakrasan|shekzeer"] = { 4, 3, 48, 89 },
			["Jakamaestro|shekzeer"] = { 6, 1, 10, 106 },
			["Mythrugun|garalon"] = { 4, 3, 29, 15 },
			["Savexx|shekzeer"] = { 4, 3, 35, 56 },
			["ßonnießlue|shekzeer"] = { 6, 1, 0, 106 },
			["Tsukuyommi|garalon"] = { 4, 3, 29, 19 },
			["Rp|shekzeer"] = { 4, 2, 13, 120 },
			["Parkettaszeg|shekzeer"] = { 0, 4, -59, 106 },
			["Ròèls|shekzeer"] = { 0, 4, -69, 106 },
			["Seera|shekzeer"] = { 1, 3, 17, 83 },
			["Struviouse|hoptallus"] = { 0, 4, 0, 159 },
			["Madapasaax|shekzeer"] = { 3, 0, 13, 106 },
			["Karnex|shekzeer"] = { 0, 2, -14, 106 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 4, 12, -10, 56 },
			["Madapasaax|shekzeer"] = { 11, 0, 52, 106 },
			["Chakrasan|shekzeer"] = { 4, 3, 48, 89 },
			["Jakamaestro|shekzeer"] = { 6, 1, 10, 106 },
			["Mythrugun|garalon"] = { 4, 3, 29, 15 },
			["ßonnießlue|shekzeer"] = { 6, 1, 0, 106 },
			["Tsukuyommi|garalon"] = { 4, 3, 29, 19 },
			["Rp|shekzeer"] = { 4, 2, 13, 120 },
			["Talbyfirst|shekzeer"] = { 0, 5, -22, 281 },
			["Derxibro|shekzeer"] = { 1, 3, -17, 265 },
			["Karnex|shekzeer"] = { 1, 3, -14, 106 },
			["Parkettaszeg|shekzeer"] = { 0, 4, -59, 106 },
			["Ròèls|shekzeer"] = { 0, 4, -69, 106 },
			["Seera|shekzeer"] = { 1, 3, 17, 83 },
			["Sofear|everlook"] = { 0, 4, -21, 286 },
			["Struviouse|hoptallus"] = { 0, 4, 0, 159 },
			["Taillung|shekzeer"] = { 4, 0, 21, 250 },
			["Madaurmada|shekzeer"] = { 1, 0, 1, 286 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 4, 12, -10, 56 },
			["Madapasaax|shekzeer"] = { 11, 0, 52, 106 },
			["Chakrasan|shekzeer"] = { 4, 3, 48, 89 },
			["Jakamaestro|shekzeer"] = { 6, 1, 10, 106 },
			["Mythrugun|garalon"] = { 4, 3, 29, 15 },
			["ßonnießlue|shekzeer"] = { 6, 1, 0, 106 },
			["Tsukuyommi|garalon"] = { 4, 3, 29, 19 },
			["Rp|shekzeer"] = { 4, 2, 13, 120 },
			["Talbyfirst|shekzeer"] = { 0, 5, -22, 281 },
			["Derxibro|shekzeer"] = { 1, 3, -17, 265 },
			["Karnex|shekzeer"] = { 1, 3, -14, 106 },
			["Parkettaszeg|shekzeer"] = { 0, 4, -59, 106 },
			["Ròèls|shekzeer"] = { 0, 4, -69, 106 },
			["Seera|shekzeer"] = { 1, 3, 17, 83 },
			["Sofear|everlook"] = { 0, 4, -21, 286 },
			["Struviouse|hoptallus"] = { 0, 4, 0, 159 },
			["Taillung|shekzeer"] = { 4, 0, 21, 250 },
			["Goagil|shekzeer"] = { 1, 0, 10, 399 },
			["Madaurmada|shekzeer"] = { 1, 0, 1, 286 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 4, 12, -10, 56 },
			["Kream|shekzeer"] = { 5, 7, 12, 1366 },
			["Madapasaax|shekzeer"] = { 11, 0, 52, 106 },
			["ßonnießlue|shekzeer"] = { 9, 2, 3, 106 },
			["Lilrooster|shekzeer"] = { 3, 7, -38, 1325 },
			["Santanå|shekzeer"] = { 3, 7, 48, 1325 },
			["Chakrasan|shekzeer"] = { 4, 3, 48, 89 },
			["Jáakux|shekzeer"] = { 3, 4, -17, 1260 },
			["Jakamaestro|shekzeer"] = { 6, 1, 10, 106 },
			["Mythrugun|garalon"] = { 4, 3, 29, 15 },
			["Thepríest|mirage-raceway"] = { 3, 4, -6, 1350 },
			["Tsukuyommi|garalon"] = { 4, 3, 29, 19 },
			["Backtobsns|norushen"] = { 6, 0, 142, 1366 },
			["Jeffkaplan|shekzeer"] = { 6, 0, 113, 1402 },
			["Rp|shekzeer"] = { 4, 2, 13, 120 },
			["Madaurmada|shekzeer"] = { 3, 2, -17, 286 },
			["Rv|shekzeer"] = { 2, 3, 12, 1411 },
			["Talbyfirst|shekzeer"] = { 0, 5, -22, 281 },
			["Derxibro|shekzeer"] = { 1, 3, -17, 265 },
			["Gavno|shekzeer"] = { 4, 0, 4, 1242 },
			["Karnex|shekzeer"] = { 1, 3, -14, 106 },
			["Parkettaszeg|shekzeer"] = { 0, 4, -59, 106 },
			["Ròèls|shekzeer"] = { 0, 4, -69, 106 },
			["Seera|shekzeer"] = { 1, 3, 17, 83 },
			["Sofear|everlook"] = { 0, 4, -21, 286 },
			["Struviouse|hoptallus"] = { 0, 4, 0, 159 },
			["Taillung|shekzeer"] = { 4, 0, 21, 250 },
			["Tilirao|mirage-raceway"] = { 0, 4, -21, 1366 },
			["Hayvanqt|shekzeer"] = { 1, 2, 10, 1384 },
			["Revenânt|shekzeer"] = { 0, 2, 0, 1366 },
			["Cuñadita|garalon"] = { 0, 1, -3, 1366 },
			["Goagil|shekzeer"] = { 1, 0, 10, 399 },
			["Ilir|everlook"] = { 0, 1, -13, 1366 },
			["Sînîster|shekzeer"] = { 0, 1, 0, 1366 },
		},
	},
}

