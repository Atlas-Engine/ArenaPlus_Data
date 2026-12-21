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
	built = 1797894021,
	builtText = "2026-12-21 06:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Cavitonnee|everlook"] = { 2, 2, -14, 55 },
			["Fiftyzen|everlook"] = { 2, 2, -14, 53 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Chakrasan|shekzeer"] = { 4, 3, 48, 149 },
			["Jakamaestro|shekzeer"] = { 6, 1, 10, 166 },
			["Mythrugun|garalon"] = { 4, 3, 29, 75 },
			["Savexx|shekzeer"] = { 4, 3, 35, 116 },
			["ßonnießlue|shekzeer"] = { 6, 1, 0, 166 },
			["Tsukuyommi|garalon"] = { 4, 3, 29, 79 },
			["Rp|shekzeer"] = { 4, 2, 13, 180 },
			["Cavitonnee|everlook"] = { 2, 2, -14, 55 },
			["Fiftyzen|everlook"] = { 2, 2, -14, 53 },
			["Parkettaszeg|shekzeer"] = { 0, 4, -59, 166 },
			["Ròèls|shekzeer"] = { 0, 4, -69, 166 },
			["Seera|shekzeer"] = { 1, 3, 17, 143 },
			["Madapasaax|shekzeer"] = { 3, 0, 13, 166 },
			["Karnex|shekzeer"] = { 0, 2, -14, 166 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 4, 12, -10, 116 },
			["Madapasaax|shekzeer"] = { 11, 0, 52, 166 },
			["Chakrasan|shekzeer"] = { 4, 3, 48, 149 },
			["Jakamaestro|shekzeer"] = { 6, 1, 10, 166 },
			["Mythrugun|garalon"] = { 4, 3, 29, 75 },
			["ßonnießlue|shekzeer"] = { 6, 1, 0, 166 },
			["Tsukuyommi|garalon"] = { 4, 3, 29, 79 },
			["Rp|shekzeer"] = { 4, 2, 13, 180 },
			["Talbyfirst|shekzeer"] = { 0, 5, -22, 341 },
			["Cavitonnee|everlook"] = { 2, 2, -14, 55 },
			["Derxibro|shekzeer"] = { 1, 3, -17, 325 },
			["Fiftyzen|everlook"] = { 2, 2, -14, 53 },
			["Karnex|shekzeer"] = { 1, 3, -14, 166 },
			["Parkettaszeg|shekzeer"] = { 0, 4, -59, 166 },
			["Ròèls|shekzeer"] = { 0, 4, -69, 166 },
			["Seera|shekzeer"] = { 1, 3, 17, 143 },
			["Sofear|everlook"] = { 0, 4, -21, 346 },
			["Struviouse|hoptallus"] = { 0, 4, 0, 219 },
			["Taillung|shekzeer"] = { 4, 0, 21, 310 },
			["Madaurmada|shekzeer"] = { 1, 0, 1, 346 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 4, 12, -10, 116 },
			["Madapasaax|shekzeer"] = { 11, 0, 52, 166 },
			["Chakrasan|shekzeer"] = { 4, 3, 48, 149 },
			["Jakamaestro|shekzeer"] = { 6, 1, 10, 166 },
			["Mythrugun|garalon"] = { 4, 3, 29, 75 },
			["ßonnießlue|shekzeer"] = { 6, 1, 0, 166 },
			["Tsukuyommi|garalon"] = { 4, 3, 29, 79 },
			["Rp|shekzeer"] = { 4, 2, 13, 180 },
			["Talbyfirst|shekzeer"] = { 0, 5, -22, 341 },
			["Cavitonnee|everlook"] = { 2, 2, -14, 55 },
			["Derxibro|shekzeer"] = { 1, 3, -17, 325 },
			["Fiftyzen|everlook"] = { 2, 2, -14, 53 },
			["Karnex|shekzeer"] = { 1, 3, -14, 166 },
			["Parkettaszeg|shekzeer"] = { 0, 4, -59, 166 },
			["Ròèls|shekzeer"] = { 0, 4, -69, 166 },
			["Seera|shekzeer"] = { 1, 3, 17, 143 },
			["Sofear|everlook"] = { 0, 4, -21, 346 },
			["Struviouse|hoptallus"] = { 0, 4, 0, 219 },
			["Taillung|shekzeer"] = { 4, 0, 21, 310 },
			["Goagil|shekzeer"] = { 1, 0, 10, 459 },
			["Madaurmada|shekzeer"] = { 1, 0, 1, 346 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 4, 12, -10, 116 },
			["Kream|shekzeer"] = { 5, 7, 12, 1426 },
			["Madapasaax|shekzeer"] = { 11, 0, 52, 166 },
			["ßonnießlue|shekzeer"] = { 9, 2, 3, 166 },
			["Lilrooster|shekzeer"] = { 3, 7, -38, 1385 },
			["Santanå|shekzeer"] = { 3, 7, 48, 1385 },
			["Chakrasan|shekzeer"] = { 4, 3, 48, 149 },
			["Jáakux|shekzeer"] = { 3, 4, -17, 1320 },
			["Jakamaestro|shekzeer"] = { 6, 1, 10, 166 },
			["Mythrugun|garalon"] = { 4, 3, 29, 75 },
			["Thepríest|mirage-raceway"] = { 3, 4, -6, 1410 },
			["Tsukuyommi|garalon"] = { 4, 3, 29, 79 },
			["Backtobsns|norushen"] = { 6, 0, 142, 1426 },
			["Rp|shekzeer"] = { 4, 2, 13, 180 },
			["Madaurmada|shekzeer"] = { 3, 2, -17, 346 },
			["Talbyfirst|shekzeer"] = { 0, 5, -22, 341 },
			["Cavitonnee|everlook"] = { 2, 2, -14, 55 },
			["Derxibro|shekzeer"] = { 1, 3, -17, 325 },
			["Fiftyzen|everlook"] = { 2, 2, -14, 53 },
			["Gavno|shekzeer"] = { 4, 0, 4, 1302 },
			["Karnex|shekzeer"] = { 1, 3, -14, 166 },
			["Parkettaszeg|shekzeer"] = { 0, 4, -59, 166 },
			["Ròèls|shekzeer"] = { 0, 4, -69, 166 },
			["Seera|shekzeer"] = { 1, 3, 17, 143 },
			["Sofear|everlook"] = { 0, 4, -21, 346 },
			["Struviouse|hoptallus"] = { 0, 4, 0, 219 },
			["Taillung|shekzeer"] = { 4, 0, 21, 310 },
			["Tilirao|mirage-raceway"] = { 0, 4, -21, 1426 },
			["Revenânt|shekzeer"] = { 0, 2, 0, 1426 },
			["Cuñadita|garalon"] = { 0, 1, -3, 1426 },
			["Goagil|shekzeer"] = { 1, 0, 10, 459 },
			["Ilir|everlook"] = { 0, 1, -13, 1426 },
			["Sînîster|shekzeer"] = { 0, 1, 0, 1426 },
		},
	},
}

