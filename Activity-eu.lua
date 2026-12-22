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
	built = 1797901225,
	builtText = "2026-12-21 08:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Gavno|shekzeer"] = { 4, 4, -44, 43 },
			["ßonnießlue|shekzeer"] = { 4, 4, -47, 43 },
			["Derxibro|shekzeer"] = { 2, 3, -2, 32 },
			["Jakamoto|shekzeer"] = { 2, 2, 5, 53 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["ßonnießlue|shekzeer"] = { 17, 8, -13, 43 },
			["Gavno|shekzeer"] = { 15, 8, -12, 43 },
			["Jakamaestro|shekzeer"] = { 4, 10, -74, 116 },
			["Biggestegoeu|shekzeer"] = { 8, 5, -4, 92 },
			["Madaurmada|shekzeer"] = { 2, 10, -77, 106 },
			["Derxibro|shekzeer"] = { 2, 3, -2, 32 },
			["Holyknightlx|shekzeer"] = { 3, 2, 21, 80 },
			["Roels|shekzeer"] = { 3, 2, 13, 80 },
			["Cavitonnee|everlook"] = { 2, 2, -14, 175 },
			["Fiftyzen|everlook"] = { 2, 2, -14, 173 },
			["Jakamoto|shekzeer"] = { 2, 2, 5, 53 },
			["Straviouse|hoptallus"] = { 0, 2, -11, 106 },
			["Pizzapizza|shekzeer"] = { 0, 1, -3, 106 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["ßonnießlue|shekzeer"] = { 23, 9, -13, 43 },
			["Gavno|shekzeer"] = { 15, 8, -12, 43 },
			["Jakamaestro|shekzeer"] = { 10, 11, -64, 116 },
			["Biggestegoeu|shekzeer"] = { 8, 5, -4, 92 },
			["Madaurmada|shekzeer"] = { 2, 10, -77, 106 },
			["Chakrasan|shekzeer"] = { 4, 3, 48, 269 },
			["Mythrugun|garalon"] = { 4, 3, 29, 195 },
			["Savexx|shekzeer"] = { 4, 3, 35, 236 },
			["Tsukuyommi|garalon"] = { 4, 3, 29, 199 },
			["Rp|shekzeer"] = { 4, 2, 13, 300 },
			["Derxibro|shekzeer"] = { 2, 3, -2, 32 },
			["Holyknightlx|shekzeer"] = { 3, 2, 21, 80 },
			["Roels|shekzeer"] = { 3, 2, 13, 80 },
			["Cavitonnee|everlook"] = { 2, 2, -14, 175 },
			["Fiftyzen|everlook"] = { 2, 2, -14, 173 },
			["Jakamoto|shekzeer"] = { 2, 2, 5, 53 },
			["Parkettaszeg|shekzeer"] = { 0, 4, -59, 286 },
			["Ròèls|shekzeer"] = { 0, 4, -69, 286 },
			["Seera|shekzeer"] = { 1, 3, 17, 263 },
			["Struviouse|hoptallus"] = { 0, 4, 0, 339 },
			["Madapasaax|shekzeer"] = { 3, 0, 13, 286 },
			["Karnex|shekzeer"] = { 0, 2, -14, 286 },
			["Straviouse|hoptallus"] = { 0, 2, -11, 106 },
			["Pizzapizza|shekzeer"] = { 0, 1, -3, 106 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["ßonnießlue|shekzeer"] = { 23, 9, -13, 43 },
			["Gavno|shekzeer"] = { 15, 8, -12, 43 },
			["Jakamaestro|shekzeer"] = { 10, 11, -64, 116 },
			["Savexx|shekzeer"] = { 4, 12, -10, 236 },
			["Biggestegoeu|shekzeer"] = { 8, 5, -4, 92 },
			["Madaurmada|shekzeer"] = { 3, 10, -76, 106 },
			["Madapasaax|shekzeer"] = { 11, 0, 52, 286 },
			["Derxibro|shekzeer"] = { 3, 6, -19, 32 },
			["Chakrasan|shekzeer"] = { 4, 3, 48, 269 },
			["Mythrugun|garalon"] = { 4, 3, 29, 195 },
			["Tsukuyommi|garalon"] = { 4, 3, 29, 199 },
			["Rp|shekzeer"] = { 4, 2, 13, 300 },
			["Holyknightlx|shekzeer"] = { 3, 2, 21, 80 },
			["Roels|shekzeer"] = { 3, 2, 13, 80 },
			["Talbyfirst|shekzeer"] = { 0, 5, -22, 461 },
			["Cavitonnee|everlook"] = { 2, 2, -14, 175 },
			["Fiftyzen|everlook"] = { 2, 2, -14, 173 },
			["Jakamoto|shekzeer"] = { 2, 2, 5, 53 },
			["Karnex|shekzeer"] = { 1, 3, -14, 286 },
			["Parkettaszeg|shekzeer"] = { 0, 4, -59, 286 },
			["Ròèls|shekzeer"] = { 0, 4, -69, 286 },
			["Seera|shekzeer"] = { 1, 3, 17, 263 },
			["Sofear|everlook"] = { 0, 4, -21, 466 },
			["Struviouse|hoptallus"] = { 0, 4, 0, 339 },
			["Taillung|shekzeer"] = { 4, 0, 21, 430 },
			["Straviouse|hoptallus"] = { 0, 2, -11, 106 },
			["Goagil|shekzeer"] = { 1, 0, 10, 579 },
			["Pizzapizza|shekzeer"] = { 0, 1, -3, 106 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["ßonnießlue|shekzeer"] = { 25, 10, -11, 43 },
			["Gavno|shekzeer"] = { 18, 8, -9, 43 },
			["Jakamaestro|shekzeer"] = { 10, 11, -64, 116 },
			["Savexx|shekzeer"] = { 4, 12, -10, 236 },
			["Biggestegoeu|shekzeer"] = { 8, 5, -4, 92 },
			["Madaurmada|shekzeer"] = { 3, 10, -76, 106 },
			["Madapasaax|shekzeer"] = { 11, 0, 52, 286 },
			["Derxibro|shekzeer"] = { 3, 6, -19, 32 },
			["Chakrasan|shekzeer"] = { 4, 3, 48, 269 },
			["Mythrugun|garalon"] = { 4, 3, 29, 195 },
			["Tsukuyommi|garalon"] = { 4, 3, 29, 199 },
			["Rp|shekzeer"] = { 4, 2, 13, 300 },
			["Holyknightlx|shekzeer"] = { 3, 2, 21, 80 },
			["Roels|shekzeer"] = { 3, 2, 13, 80 },
			["Talbyfirst|shekzeer"] = { 0, 5, -22, 461 },
			["Cavitonnee|everlook"] = { 2, 2, -14, 175 },
			["Fiftyzen|everlook"] = { 2, 2, -14, 173 },
			["Jakamoto|shekzeer"] = { 2, 2, 5, 53 },
			["Karnex|shekzeer"] = { 1, 3, -14, 286 },
			["Parkettaszeg|shekzeer"] = { 0, 4, -59, 286 },
			["Ròèls|shekzeer"] = { 0, 4, -69, 286 },
			["Seera|shekzeer"] = { 1, 3, 17, 263 },
			["Sofear|everlook"] = { 0, 4, -21, 466 },
			["Struviouse|hoptallus"] = { 0, 4, 0, 339 },
			["Taillung|shekzeer"] = { 4, 0, 21, 430 },
			["Straviouse|hoptallus"] = { 0, 2, -11, 106 },
			["Goagil|shekzeer"] = { 1, 0, 10, 579 },
			["Pizzapizza|shekzeer"] = { 0, 1, -3, 106 },
		},
	},
}

