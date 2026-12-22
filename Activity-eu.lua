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
	built = 1797915626,
	builtText = "2026-12-22 12:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Karnex|shekzeer"] = { 2, 3, 3, 166 },
			["Madaurmada|shekzeer"] = { 2, 2, 9, 166 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["ßonnießlue|shekzeer"] = { 17, 8, -13, 283 },
			["Gavno|shekzeer"] = { 15, 8, -12, 283 },
			["Madaurmada|shekzeer"] = { 4, 12, -68, 166 },
			["Jakamaestro|shekzeer"] = { 4, 10, -74, 356 },
			["Biggestegoeu|shekzeer"] = { 8, 5, -4, 332 },
			["Derxibro|shekzeer"] = { 2, 3, -2, 272 },
			["Holyknightlx|shekzeer"] = { 3, 2, 21, 320 },
			["Karnex|shekzeer"] = { 2, 3, 3, 166 },
			["Roels|shekzeer"] = { 3, 2, 13, 320 },
			["Jakamoto|shekzeer"] = { 2, 2, 5, 293 },
			["Straviouse|hoptallus"] = { 0, 2, -11, 346 },
			["Pizzapizza|shekzeer"] = { 0, 1, -3, 346 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["ßonnießlue|shekzeer"] = { 23, 9, -13, 283 },
			["Gavno|shekzeer"] = { 15, 8, -12, 283 },
			["Jakamaestro|shekzeer"] = { 10, 11, -64, 356 },
			["Madaurmada|shekzeer"] = { 5, 12, -67, 166 },
			["Savexx|shekzeer"] = { 4, 12, -10, 476 },
			["Biggestegoeu|shekzeer"] = { 8, 5, -4, 332 },
			["Madapasaax|shekzeer"] = { 11, 0, 52, 526 },
			["Derxibro|shekzeer"] = { 3, 6, -19, 272 },
			["Karnex|shekzeer"] = { 3, 6, -11, 166 },
			["Chakrasan|shekzeer"] = { 4, 3, 48, 509 },
			["Mythrugun|garalon"] = { 4, 3, 29, 435 },
			["Tsukuyommi|garalon"] = { 4, 3, 29, 439 },
			["Rp|shekzeer"] = { 4, 2, 13, 540 },
			["Holyknightlx|shekzeer"] = { 3, 2, 21, 320 },
			["Roels|shekzeer"] = { 3, 2, 13, 320 },
			["Talbyfirst|shekzeer"] = { 0, 5, -22, 701 },
			["Cavitonnee|everlook"] = { 2, 2, -14, 415 },
			["Fiftyzen|everlook"] = { 2, 2, -14, 413 },
			["Jakamoto|shekzeer"] = { 2, 2, 5, 293 },
			["Parkettaszeg|shekzeer"] = { 0, 4, -59, 526 },
			["Ròèls|shekzeer"] = { 0, 4, -69, 526 },
			["Seera|shekzeer"] = { 1, 3, 17, 503 },
			["Sofear|everlook"] = { 0, 4, -21, 706 },
			["Struviouse|hoptallus"] = { 0, 4, 0, 579 },
			["Taillung|shekzeer"] = { 4, 0, 21, 670 },
			["Straviouse|hoptallus"] = { 0, 2, -11, 346 },
			["Pizzapizza|shekzeer"] = { 0, 1, -3, 346 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["ßonnießlue|shekzeer"] = { 23, 9, -13, 283 },
			["Gavno|shekzeer"] = { 15, 8, -12, 283 },
			["Jakamaestro|shekzeer"] = { 10, 11, -64, 356 },
			["Madaurmada|shekzeer"] = { 5, 12, -67, 166 },
			["Savexx|shekzeer"] = { 4, 12, -10, 476 },
			["Biggestegoeu|shekzeer"] = { 8, 5, -4, 332 },
			["Madapasaax|shekzeer"] = { 11, 0, 52, 526 },
			["Derxibro|shekzeer"] = { 3, 6, -19, 272 },
			["Karnex|shekzeer"] = { 3, 6, -11, 166 },
			["Chakrasan|shekzeer"] = { 4, 3, 48, 509 },
			["Mythrugun|garalon"] = { 4, 3, 29, 435 },
			["Tsukuyommi|garalon"] = { 4, 3, 29, 439 },
			["Rp|shekzeer"] = { 4, 2, 13, 540 },
			["Holyknightlx|shekzeer"] = { 3, 2, 21, 320 },
			["Roels|shekzeer"] = { 3, 2, 13, 320 },
			["Talbyfirst|shekzeer"] = { 0, 5, -22, 701 },
			["Cavitonnee|everlook"] = { 2, 2, -14, 415 },
			["Fiftyzen|everlook"] = { 2, 2, -14, 413 },
			["Jakamoto|shekzeer"] = { 2, 2, 5, 293 },
			["Parkettaszeg|shekzeer"] = { 0, 4, -59, 526 },
			["Ròèls|shekzeer"] = { 0, 4, -69, 526 },
			["Seera|shekzeer"] = { 1, 3, 17, 503 },
			["Sofear|everlook"] = { 0, 4, -21, 706 },
			["Struviouse|hoptallus"] = { 0, 4, 0, 579 },
			["Taillung|shekzeer"] = { 4, 0, 21, 670 },
			["Straviouse|hoptallus"] = { 0, 2, -11, 346 },
			["Goagil|shekzeer"] = { 1, 0, 10, 819 },
			["Pizzapizza|shekzeer"] = { 0, 1, -3, 346 },
		},
	},
}

