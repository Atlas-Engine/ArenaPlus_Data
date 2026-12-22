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
	built = 1797897621,
	builtText = "2026-12-21 07:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["ßonnießlue|shekzeer"] = { 13, 4, 34, 46 },
			["Gavno|shekzeer"] = { 11, 4, 32, 46 },
			["Jakamaestro|shekzeer"] = { 4, 10, -74, 56 },
			["Biggestegoeu|shekzeer"] = { 8, 5, -4, 32 },
			["Madaurmada|shekzeer"] = { 2, 10, -77, 46 },
			["Holyknightlx|shekzeer"] = { 3, 2, 21, 20 },
			["Roels|shekzeer"] = { 3, 2, 13, 20 },
			["Straviouse|hoptallus"] = { 0, 2, -11, 46 },
			["Pizzapizza|shekzeer"] = { 0, 1, -3, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["ßonnießlue|shekzeer"] = { 13, 4, 34, 46 },
			["Gavno|shekzeer"] = { 11, 4, 32, 46 },
			["Jakamaestro|shekzeer"] = { 4, 10, -74, 56 },
			["Biggestegoeu|shekzeer"] = { 8, 5, -4, 32 },
			["Madaurmada|shekzeer"] = { 2, 10, -77, 46 },
			["Mythrugun|garalon"] = { 3, 3, 12, 135 },
			["Tsukuyommi|garalon"] = { 3, 3, 12, 139 },
			["Holyknightlx|shekzeer"] = { 3, 2, 21, 20 },
			["Roels|shekzeer"] = { 3, 2, 13, 20 },
			["Cavitonnee|everlook"] = { 2, 2, -14, 115 },
			["Fiftyzen|everlook"] = { 2, 2, -14, 113 },
			["Savexx|shekzeer"] = { 1, 2, -4, 176 },
			["Straviouse|hoptallus"] = { 0, 2, -11, 46 },
			["Pizzapizza|shekzeer"] = { 0, 1, -3, 46 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["ßonnießlue|shekzeer"] = { 19, 5, 34, 46 },
			["Jakamaestro|shekzeer"] = { 10, 11, -64, 56 },
			["Gavno|shekzeer"] = { 11, 4, 32, 46 },
			["Biggestegoeu|shekzeer"] = { 8, 5, -4, 32 },
			["Madaurmada|shekzeer"] = { 2, 10, -77, 46 },
			["Savexx|shekzeer"] = { 4, 4, 31, 176 },
			["Chakrasan|shekzeer"] = { 4, 3, 48, 209 },
			["Mythrugun|garalon"] = { 4, 3, 29, 135 },
			["Tsukuyommi|garalon"] = { 4, 3, 29, 139 },
			["Rp|shekzeer"] = { 4, 2, 13, 240 },
			["Holyknightlx|shekzeer"] = { 3, 2, 21, 20 },
			["Roels|shekzeer"] = { 3, 2, 13, 20 },
			["Cavitonnee|everlook"] = { 2, 2, -14, 115 },
			["Fiftyzen|everlook"] = { 2, 2, -14, 113 },
			["Parkettaszeg|shekzeer"] = { 0, 4, -59, 226 },
			["Ròèls|shekzeer"] = { 0, 4, -69, 226 },
			["Seera|shekzeer"] = { 1, 3, 17, 203 },
			["Struviouse|hoptallus"] = { 0, 4, 0, 279 },
			["Madapasaax|shekzeer"] = { 3, 0, 13, 226 },
			["Karnex|shekzeer"] = { 0, 2, -14, 226 },
			["Straviouse|hoptallus"] = { 0, 2, -11, 46 },
			["Pizzapizza|shekzeer"] = { 0, 1, -3, 46 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["ßonnießlue|shekzeer"] = { 19, 5, 34, 46 },
			["Jakamaestro|shekzeer"] = { 10, 11, -64, 56 },
			["Savexx|shekzeer"] = { 4, 12, -10, 176 },
			["Gavno|shekzeer"] = { 11, 4, 32, 46 },
			["Biggestegoeu|shekzeer"] = { 8, 5, -4, 32 },
			["Madaurmada|shekzeer"] = { 3, 10, -76, 46 },
			["Madapasaax|shekzeer"] = { 11, 0, 52, 226 },
			["Chakrasan|shekzeer"] = { 4, 3, 48, 209 },
			["Mythrugun|garalon"] = { 4, 3, 29, 135 },
			["Tsukuyommi|garalon"] = { 4, 3, 29, 139 },
			["Rp|shekzeer"] = { 4, 2, 13, 240 },
			["Holyknightlx|shekzeer"] = { 3, 2, 21, 20 },
			["Roels|shekzeer"] = { 3, 2, 13, 20 },
			["Talbyfirst|shekzeer"] = { 0, 5, -22, 401 },
			["Cavitonnee|everlook"] = { 2, 2, -14, 115 },
			["Derxibro|shekzeer"] = { 1, 3, -17, 385 },
			["Fiftyzen|everlook"] = { 2, 2, -14, 113 },
			["Karnex|shekzeer"] = { 1, 3, -14, 226 },
			["Parkettaszeg|shekzeer"] = { 0, 4, -59, 226 },
			["Ròèls|shekzeer"] = { 0, 4, -69, 226 },
			["Seera|shekzeer"] = { 1, 3, 17, 203 },
			["Sofear|everlook"] = { 0, 4, -21, 406 },
			["Struviouse|hoptallus"] = { 0, 4, 0, 279 },
			["Taillung|shekzeer"] = { 4, 0, 21, 370 },
			["Straviouse|hoptallus"] = { 0, 2, -11, 46 },
			["Goagil|shekzeer"] = { 1, 0, 10, 519 },
			["Pizzapizza|shekzeer"] = { 0, 1, -3, 46 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["ßonnießlue|shekzeer"] = { 21, 6, 36, 46 },
			["Jakamaestro|shekzeer"] = { 10, 11, -64, 56 },
			["Gavno|shekzeer"] = { 14, 4, 35, 46 },
			["Savexx|shekzeer"] = { 4, 12, -10, 176 },
			["Biggestegoeu|shekzeer"] = { 8, 5, -4, 32 },
			["Madaurmada|shekzeer"] = { 3, 10, -76, 46 },
			["Madapasaax|shekzeer"] = { 11, 0, 52, 226 },
			["Chakrasan|shekzeer"] = { 4, 3, 48, 209 },
			["Mythrugun|garalon"] = { 4, 3, 29, 135 },
			["Tsukuyommi|garalon"] = { 4, 3, 29, 139 },
			["Rp|shekzeer"] = { 4, 2, 13, 240 },
			["Holyknightlx|shekzeer"] = { 3, 2, 21, 20 },
			["Roels|shekzeer"] = { 3, 2, 13, 20 },
			["Talbyfirst|shekzeer"] = { 0, 5, -22, 401 },
			["Cavitonnee|everlook"] = { 2, 2, -14, 115 },
			["Derxibro|shekzeer"] = { 1, 3, -17, 385 },
			["Fiftyzen|everlook"] = { 2, 2, -14, 113 },
			["Karnex|shekzeer"] = { 1, 3, -14, 226 },
			["Parkettaszeg|shekzeer"] = { 0, 4, -59, 226 },
			["Ròèls|shekzeer"] = { 0, 4, -69, 226 },
			["Seera|shekzeer"] = { 1, 3, 17, 203 },
			["Sofear|everlook"] = { 0, 4, -21, 406 },
			["Struviouse|hoptallus"] = { 0, 4, 0, 279 },
			["Taillung|shekzeer"] = { 4, 0, 21, 370 },
			["Straviouse|hoptallus"] = { 0, 2, -11, 46 },
			["Goagil|shekzeer"] = { 1, 0, 10, 519 },
			["Jáakux|shekzeer"] = { 1, 0, 3, 1380 },
			["Pizzapizza|shekzeer"] = { 0, 1, -3, 46 },
		},
	},
}

