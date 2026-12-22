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
	built = 1797908427,
	builtText = "2026-12-21 10:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Karnex|shekzeer"] = { 2, 3, 3, 46 },
			["Madaurmada|shekzeer"] = { 2, 2, 9, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Gavno|shekzeer"] = { 4, 4, -44, 163 },
			["ßonnießlue|shekzeer"] = { 4, 4, -47, 163 },
			["Derxibro|shekzeer"] = { 2, 3, -2, 152 },
			["Karnex|shekzeer"] = { 2, 3, 3, 46 },
			["Jakamoto|shekzeer"] = { 2, 2, 5, 173 },
			["Madaurmada|shekzeer"] = { 2, 2, 9, 46 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["ßonnießlue|shekzeer"] = { 17, 8, -13, 163 },
			["Gavno|shekzeer"] = { 15, 8, -12, 163 },
			["Madaurmada|shekzeer"] = { 4, 12, -68, 46 },
			["Jakamaestro|shekzeer"] = { 4, 10, -74, 236 },
			["Biggestegoeu|shekzeer"] = { 8, 5, -4, 212 },
			["Mythrugun|garalon"] = { 3, 3, 12, 315 },
			["Tsukuyommi|garalon"] = { 3, 3, 12, 319 },
			["Derxibro|shekzeer"] = { 2, 3, -2, 152 },
			["Holyknightlx|shekzeer"] = { 3, 2, 21, 200 },
			["Karnex|shekzeer"] = { 2, 3, 3, 46 },
			["Roels|shekzeer"] = { 3, 2, 13, 200 },
			["Cavitonnee|everlook"] = { 2, 2, -14, 295 },
			["Fiftyzen|everlook"] = { 2, 2, -14, 293 },
			["Jakamoto|shekzeer"] = { 2, 2, 5, 173 },
			["Savexx|shekzeer"] = { 1, 2, -4, 356 },
			["Straviouse|hoptallus"] = { 0, 2, -11, 226 },
			["Pizzapizza|shekzeer"] = { 0, 1, -3, 226 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["ßonnießlue|shekzeer"] = { 23, 9, -13, 163 },
			["Gavno|shekzeer"] = { 15, 8, -12, 163 },
			["Jakamaestro|shekzeer"] = { 10, 11, -64, 236 },
			["Madaurmada|shekzeer"] = { 5, 12, -67, 46 },
			["Savexx|shekzeer"] = { 4, 12, -10, 356 },
			["Biggestegoeu|shekzeer"] = { 8, 5, -4, 212 },
			["Madapasaax|shekzeer"] = { 11, 0, 52, 406 },
			["Derxibro|shekzeer"] = { 3, 6, -19, 152 },
			["Karnex|shekzeer"] = { 3, 6, -11, 46 },
			["Chakrasan|shekzeer"] = { 4, 3, 48, 389 },
			["Mythrugun|garalon"] = { 4, 3, 29, 315 },
			["Tsukuyommi|garalon"] = { 4, 3, 29, 319 },
			["Rp|shekzeer"] = { 4, 2, 13, 420 },
			["Holyknightlx|shekzeer"] = { 3, 2, 21, 200 },
			["Roels|shekzeer"] = { 3, 2, 13, 200 },
			["Talbyfirst|shekzeer"] = { 0, 5, -22, 581 },
			["Cavitonnee|everlook"] = { 2, 2, -14, 295 },
			["Fiftyzen|everlook"] = { 2, 2, -14, 293 },
			["Jakamoto|shekzeer"] = { 2, 2, 5, 173 },
			["Parkettaszeg|shekzeer"] = { 0, 4, -59, 406 },
			["Ròèls|shekzeer"] = { 0, 4, -69, 406 },
			["Seera|shekzeer"] = { 1, 3, 17, 383 },
			["Sofear|everlook"] = { 0, 4, -21, 586 },
			["Struviouse|hoptallus"] = { 0, 4, 0, 459 },
			["Taillung|shekzeer"] = { 4, 0, 21, 550 },
			["Straviouse|hoptallus"] = { 0, 2, -11, 226 },
			["Goagil|shekzeer"] = { 1, 0, 10, 699 },
			["Pizzapizza|shekzeer"] = { 0, 1, -3, 226 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["ßonnießlue|shekzeer"] = { 23, 9, -13, 163 },
			["Gavno|shekzeer"] = { 15, 8, -12, 163 },
			["Jakamaestro|shekzeer"] = { 10, 11, -64, 236 },
			["Madaurmada|shekzeer"] = { 5, 12, -67, 46 },
			["Savexx|shekzeer"] = { 4, 12, -10, 356 },
			["Biggestegoeu|shekzeer"] = { 8, 5, -4, 212 },
			["Madapasaax|shekzeer"] = { 11, 0, 52, 406 },
			["Derxibro|shekzeer"] = { 3, 6, -19, 152 },
			["Karnex|shekzeer"] = { 3, 6, -11, 46 },
			["Chakrasan|shekzeer"] = { 4, 3, 48, 389 },
			["Mythrugun|garalon"] = { 4, 3, 29, 315 },
			["Tsukuyommi|garalon"] = { 4, 3, 29, 319 },
			["Rp|shekzeer"] = { 4, 2, 13, 420 },
			["Holyknightlx|shekzeer"] = { 3, 2, 21, 200 },
			["Roels|shekzeer"] = { 3, 2, 13, 200 },
			["Talbyfirst|shekzeer"] = { 0, 5, -22, 581 },
			["Cavitonnee|everlook"] = { 2, 2, -14, 295 },
			["Fiftyzen|everlook"] = { 2, 2, -14, 293 },
			["Jakamoto|shekzeer"] = { 2, 2, 5, 173 },
			["Parkettaszeg|shekzeer"] = { 0, 4, -59, 406 },
			["Ròèls|shekzeer"] = { 0, 4, -69, 406 },
			["Seera|shekzeer"] = { 1, 3, 17, 383 },
			["Sofear|everlook"] = { 0, 4, -21, 586 },
			["Struviouse|hoptallus"] = { 0, 4, 0, 459 },
			["Taillung|shekzeer"] = { 4, 0, 21, 550 },
			["Straviouse|hoptallus"] = { 0, 2, -11, 226 },
			["Goagil|shekzeer"] = { 1, 0, 10, 699 },
			["Pizzapizza|shekzeer"] = { 0, 1, -3, 226 },
		},
	},
}

