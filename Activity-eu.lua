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
	built = 1797919225,
	builtText = "2026-12-22 01:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gavno|shekzeer"] = { 4, 4, -44, 343 },
			["ßonnießlue|shekzeer"] = { 4, 4, -47, 343 },
			["Derxibro|shekzeer"] = { 2, 3, -2, 332 },
			["Karnex|shekzeer"] = { 2, 3, 3, 226 },
			["Jakamoto|shekzeer"] = { 2, 2, 5, 353 },
			["Madaurmada|shekzeer"] = { 2, 2, 9, 226 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["ßonnießlue|shekzeer"] = { 23, 9, -13, 343 },
			["Gavno|shekzeer"] = { 15, 8, -12, 343 },
			["Jakamaestro|shekzeer"] = { 10, 11, -64, 416 },
			["Madaurmada|shekzeer"] = { 4, 12, -68, 226 },
			["Biggestegoeu|shekzeer"] = { 8, 5, -4, 392 },
			["Savexx|shekzeer"] = { 4, 4, 31, 536 },
			["Chakrasan|shekzeer"] = { 4, 3, 48, 569 },
			["Karnex|shekzeer"] = { 2, 5, -11, 226 },
			["Mythrugun|garalon"] = { 4, 3, 29, 495 },
			["Tsukuyommi|garalon"] = { 4, 3, 29, 499 },
			["Rp|shekzeer"] = { 4, 2, 13, 600 },
			["Derxibro|shekzeer"] = { 2, 3, -2, 332 },
			["Holyknightlx|shekzeer"] = { 3, 2, 21, 380 },
			["Roels|shekzeer"] = { 3, 2, 13, 380 },
			["Cavitonnee|everlook"] = { 2, 2, -14, 475 },
			["Fiftyzen|everlook"] = { 2, 2, -14, 473 },
			["Jakamoto|shekzeer"] = { 2, 2, 5, 353 },
			["Parkettaszeg|shekzeer"] = { 0, 4, -59, 586 },
			["Ròèls|shekzeer"] = { 0, 4, -69, 586 },
			["Seera|shekzeer"] = { 1, 3, 17, 563 },
			["Struviouse|hoptallus"] = { 0, 4, 0, 639 },
			["Madapasaax|shekzeer"] = { 3, 0, 13, 586 },
			["Straviouse|hoptallus"] = { 0, 2, -11, 406 },
			["Pizzapizza|shekzeer"] = { 0, 1, -3, 406 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["ßonnießlue|shekzeer"] = { 23, 9, -13, 343 },
			["Gavno|shekzeer"] = { 15, 8, -12, 343 },
			["Jakamaestro|shekzeer"] = { 10, 11, -64, 416 },
			["Madaurmada|shekzeer"] = { 5, 12, -67, 226 },
			["Savexx|shekzeer"] = { 4, 12, -10, 536 },
			["Biggestegoeu|shekzeer"] = { 8, 5, -4, 392 },
			["Madapasaax|shekzeer"] = { 11, 0, 52, 586 },
			["Derxibro|shekzeer"] = { 3, 6, -19, 332 },
			["Karnex|shekzeer"] = { 3, 6, -11, 226 },
			["Chakrasan|shekzeer"] = { 4, 3, 48, 569 },
			["Mythrugun|garalon"] = { 4, 3, 29, 495 },
			["Tsukuyommi|garalon"] = { 4, 3, 29, 499 },
			["Rp|shekzeer"] = { 4, 2, 13, 600 },
			["Holyknightlx|shekzeer"] = { 3, 2, 21, 380 },
			["Roels|shekzeer"] = { 3, 2, 13, 380 },
			["Talbyfirst|shekzeer"] = { 0, 5, -22, 761 },
			["Cavitonnee|everlook"] = { 2, 2, -14, 475 },
			["Fiftyzen|everlook"] = { 2, 2, -14, 473 },
			["Jakamoto|shekzeer"] = { 2, 2, 5, 353 },
			["Parkettaszeg|shekzeer"] = { 0, 4, -59, 586 },
			["Ròèls|shekzeer"] = { 0, 4, -69, 586 },
			["Seera|shekzeer"] = { 1, 3, 17, 563 },
			["Sofear|everlook"] = { 0, 4, -21, 766 },
			["Struviouse|hoptallus"] = { 0, 4, 0, 639 },
			["Taillung|shekzeer"] = { 4, 0, 21, 730 },
			["Straviouse|hoptallus"] = { 0, 2, -11, 406 },
			["Goagil|shekzeer"] = { 1, 0, 10, 879 },
			["Pizzapizza|shekzeer"] = { 0, 1, -3, 406 },
		},
	},
}

