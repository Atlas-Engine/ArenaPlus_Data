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
	built = 1797904825,
	builtText = "2026-12-21 09:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["ßonnießlue|shekzeer"] = { 17, 8, -13, 103 },
			["Gavno|shekzeer"] = { 15, 8, -12, 103 },
			["Jakamaestro|shekzeer"] = { 4, 10, -74, 176 },
			["Biggestegoeu|shekzeer"] = { 8, 5, -4, 152 },
			["Madaurmada|shekzeer"] = { 2, 10, -77, 166 },
			["Derxibro|shekzeer"] = { 2, 3, -2, 92 },
			["Holyknightlx|shekzeer"] = { 3, 2, 21, 140 },
			["Roels|shekzeer"] = { 3, 2, 13, 140 },
			["Jakamoto|shekzeer"] = { 2, 2, 5, 113 },
			["Straviouse|hoptallus"] = { 0, 2, -11, 166 },
			["Pizzapizza|shekzeer"] = { 0, 1, -3, 166 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["ßonnießlue|shekzeer"] = { 23, 9, -13, 103 },
			["Gavno|shekzeer"] = { 15, 8, -12, 103 },
			["Jakamaestro|shekzeer"] = { 10, 11, -64, 176 },
			["Biggestegoeu|shekzeer"] = { 8, 5, -4, 152 },
			["Madaurmada|shekzeer"] = { 2, 10, -77, 166 },
			["Chakrasan|shekzeer"] = { 4, 3, 48, 329 },
			["Mythrugun|garalon"] = { 4, 3, 29, 255 },
			["Savexx|shekzeer"] = { 4, 3, 35, 296 },
			["Tsukuyommi|garalon"] = { 4, 3, 29, 259 },
			["Rp|shekzeer"] = { 4, 2, 13, 360 },
			["Derxibro|shekzeer"] = { 2, 3, -2, 92 },
			["Holyknightlx|shekzeer"] = { 3, 2, 21, 140 },
			["Roels|shekzeer"] = { 3, 2, 13, 140 },
			["Cavitonnee|everlook"] = { 2, 2, -14, 235 },
			["Fiftyzen|everlook"] = { 2, 2, -14, 233 },
			["Jakamoto|shekzeer"] = { 2, 2, 5, 113 },
			["Parkettaszeg|shekzeer"] = { 0, 4, -59, 346 },
			["Ròèls|shekzeer"] = { 0, 4, -69, 346 },
			["Seera|shekzeer"] = { 1, 3, 17, 323 },
			["Madapasaax|shekzeer"] = { 3, 0, 13, 346 },
			["Karnex|shekzeer"] = { 0, 2, -14, 346 },
			["Straviouse|hoptallus"] = { 0, 2, -11, 166 },
			["Pizzapizza|shekzeer"] = { 0, 1, -3, 166 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["ßonnießlue|shekzeer"] = { 23, 9, -13, 103 },
			["Gavno|shekzeer"] = { 15, 8, -12, 103 },
			["Jakamaestro|shekzeer"] = { 10, 11, -64, 176 },
			["Savexx|shekzeer"] = { 4, 12, -10, 296 },
			["Biggestegoeu|shekzeer"] = { 8, 5, -4, 152 },
			["Madaurmada|shekzeer"] = { 3, 10, -76, 166 },
			["Madapasaax|shekzeer"] = { 11, 0, 52, 346 },
			["Derxibro|shekzeer"] = { 3, 6, -19, 92 },
			["Chakrasan|shekzeer"] = { 4, 3, 48, 329 },
			["Mythrugun|garalon"] = { 4, 3, 29, 255 },
			["Tsukuyommi|garalon"] = { 4, 3, 29, 259 },
			["Rp|shekzeer"] = { 4, 2, 13, 360 },
			["Holyknightlx|shekzeer"] = { 3, 2, 21, 140 },
			["Roels|shekzeer"] = { 3, 2, 13, 140 },
			["Talbyfirst|shekzeer"] = { 0, 5, -22, 521 },
			["Cavitonnee|everlook"] = { 2, 2, -14, 235 },
			["Fiftyzen|everlook"] = { 2, 2, -14, 233 },
			["Jakamoto|shekzeer"] = { 2, 2, 5, 113 },
			["Karnex|shekzeer"] = { 1, 3, -14, 346 },
			["Parkettaszeg|shekzeer"] = { 0, 4, -59, 346 },
			["Ròèls|shekzeer"] = { 0, 4, -69, 346 },
			["Seera|shekzeer"] = { 1, 3, 17, 323 },
			["Sofear|everlook"] = { 0, 4, -21, 526 },
			["Struviouse|hoptallus"] = { 0, 4, 0, 399 },
			["Taillung|shekzeer"] = { 4, 0, 21, 490 },
			["Straviouse|hoptallus"] = { 0, 2, -11, 166 },
			["Goagil|shekzeer"] = { 1, 0, 10, 639 },
			["Pizzapizza|shekzeer"] = { 0, 1, -3, 166 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["ßonnießlue|shekzeer"] = { 23, 9, -13, 103 },
			["Gavno|shekzeer"] = { 15, 8, -12, 103 },
			["Jakamaestro|shekzeer"] = { 10, 11, -64, 176 },
			["Savexx|shekzeer"] = { 4, 12, -10, 296 },
			["Biggestegoeu|shekzeer"] = { 8, 5, -4, 152 },
			["Madaurmada|shekzeer"] = { 3, 10, -76, 166 },
			["Madapasaax|shekzeer"] = { 11, 0, 52, 346 },
			["Derxibro|shekzeer"] = { 3, 6, -19, 92 },
			["Chakrasan|shekzeer"] = { 4, 3, 48, 329 },
			["Mythrugun|garalon"] = { 4, 3, 29, 255 },
			["Tsukuyommi|garalon"] = { 4, 3, 29, 259 },
			["Rp|shekzeer"] = { 4, 2, 13, 360 },
			["Holyknightlx|shekzeer"] = { 3, 2, 21, 140 },
			["Roels|shekzeer"] = { 3, 2, 13, 140 },
			["Talbyfirst|shekzeer"] = { 0, 5, -22, 521 },
			["Cavitonnee|everlook"] = { 2, 2, -14, 235 },
			["Fiftyzen|everlook"] = { 2, 2, -14, 233 },
			["Jakamoto|shekzeer"] = { 2, 2, 5, 113 },
			["Karnex|shekzeer"] = { 1, 3, -14, 346 },
			["Parkettaszeg|shekzeer"] = { 0, 4, -59, 346 },
			["Ròèls|shekzeer"] = { 0, 4, -69, 346 },
			["Seera|shekzeer"] = { 1, 3, 17, 323 },
			["Sofear|everlook"] = { 0, 4, -21, 526 },
			["Struviouse|hoptallus"] = { 0, 4, 0, 399 },
			["Taillung|shekzeer"] = { 4, 0, 21, 490 },
			["Straviouse|hoptallus"] = { 0, 2, -11, 166 },
			["Goagil|shekzeer"] = { 1, 0, 10, 639 },
			["Pizzapizza|shekzeer"] = { 0, 1, -3, 166 },
		},
	},
}

