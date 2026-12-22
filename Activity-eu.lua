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
	built = 1797912029,
	builtText = "2026-12-21 11:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Karnex|shekzeer"] = { 2, 3, 3, 106 },
			["Madaurmada|shekzeer"] = { 2, 2, 9, 106 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["ßonnießlue|shekzeer"] = { 17, 8, -13, 223 },
			["Gavno|shekzeer"] = { 15, 8, -12, 223 },
			["Madaurmada|shekzeer"] = { 4, 12, -68, 106 },
			["Jakamaestro|shekzeer"] = { 4, 10, -74, 296 },
			["Biggestegoeu|shekzeer"] = { 8, 5, -4, 272 },
			["Derxibro|shekzeer"] = { 2, 3, -2, 212 },
			["Holyknightlx|shekzeer"] = { 3, 2, 21, 260 },
			["Karnex|shekzeer"] = { 2, 3, 3, 106 },
			["Roels|shekzeer"] = { 3, 2, 13, 260 },
			["Cavitonnee|everlook"] = { 2, 2, -14, 355 },
			["Fiftyzen|everlook"] = { 2, 2, -14, 353 },
			["Jakamoto|shekzeer"] = { 2, 2, 5, 233 },
			["Straviouse|hoptallus"] = { 0, 2, -11, 286 },
			["Pizzapizza|shekzeer"] = { 0, 1, -3, 286 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["ßonnießlue|shekzeer"] = { 23, 9, -13, 223 },
			["Gavno|shekzeer"] = { 15, 8, -12, 223 },
			["Jakamaestro|shekzeer"] = { 10, 11, -64, 296 },
			["Madaurmada|shekzeer"] = { 5, 12, -67, 106 },
			["Savexx|shekzeer"] = { 4, 12, -10, 416 },
			["Biggestegoeu|shekzeer"] = { 8, 5, -4, 272 },
			["Madapasaax|shekzeer"] = { 11, 0, 52, 466 },
			["Derxibro|shekzeer"] = { 3, 6, -19, 212 },
			["Karnex|shekzeer"] = { 3, 6, -11, 106 },
			["Chakrasan|shekzeer"] = { 4, 3, 48, 449 },
			["Mythrugun|garalon"] = { 4, 3, 29, 375 },
			["Tsukuyommi|garalon"] = { 4, 3, 29, 379 },
			["Rp|shekzeer"] = { 4, 2, 13, 480 },
			["Holyknightlx|shekzeer"] = { 3, 2, 21, 260 },
			["Roels|shekzeer"] = { 3, 2, 13, 260 },
			["Talbyfirst|shekzeer"] = { 0, 5, -22, 641 },
			["Cavitonnee|everlook"] = { 2, 2, -14, 355 },
			["Fiftyzen|everlook"] = { 2, 2, -14, 353 },
			["Jakamoto|shekzeer"] = { 2, 2, 5, 233 },
			["Parkettaszeg|shekzeer"] = { 0, 4, -59, 466 },
			["Ròèls|shekzeer"] = { 0, 4, -69, 466 },
			["Seera|shekzeer"] = { 1, 3, 17, 443 },
			["Sofear|everlook"] = { 0, 4, -21, 646 },
			["Struviouse|hoptallus"] = { 0, 4, 0, 519 },
			["Taillung|shekzeer"] = { 4, 0, 21, 610 },
			["Straviouse|hoptallus"] = { 0, 2, -11, 286 },
			["Pizzapizza|shekzeer"] = { 0, 1, -3, 286 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["ßonnießlue|shekzeer"] = { 23, 9, -13, 223 },
			["Gavno|shekzeer"] = { 15, 8, -12, 223 },
			["Jakamaestro|shekzeer"] = { 10, 11, -64, 296 },
			["Madaurmada|shekzeer"] = { 5, 12, -67, 106 },
			["Savexx|shekzeer"] = { 4, 12, -10, 416 },
			["Biggestegoeu|shekzeer"] = { 8, 5, -4, 272 },
			["Madapasaax|shekzeer"] = { 11, 0, 52, 466 },
			["Derxibro|shekzeer"] = { 3, 6, -19, 212 },
			["Karnex|shekzeer"] = { 3, 6, -11, 106 },
			["Chakrasan|shekzeer"] = { 4, 3, 48, 449 },
			["Mythrugun|garalon"] = { 4, 3, 29, 375 },
			["Tsukuyommi|garalon"] = { 4, 3, 29, 379 },
			["Rp|shekzeer"] = { 4, 2, 13, 480 },
			["Holyknightlx|shekzeer"] = { 3, 2, 21, 260 },
			["Roels|shekzeer"] = { 3, 2, 13, 260 },
			["Talbyfirst|shekzeer"] = { 0, 5, -22, 641 },
			["Cavitonnee|everlook"] = { 2, 2, -14, 355 },
			["Fiftyzen|everlook"] = { 2, 2, -14, 353 },
			["Jakamoto|shekzeer"] = { 2, 2, 5, 233 },
			["Parkettaszeg|shekzeer"] = { 0, 4, -59, 466 },
			["Ròèls|shekzeer"] = { 0, 4, -69, 466 },
			["Seera|shekzeer"] = { 1, 3, 17, 443 },
			["Sofear|everlook"] = { 0, 4, -21, 646 },
			["Struviouse|hoptallus"] = { 0, 4, 0, 519 },
			["Taillung|shekzeer"] = { 4, 0, 21, 610 },
			["Straviouse|hoptallus"] = { 0, 2, -11, 286 },
			["Goagil|shekzeer"] = { 1, 0, 10, 759 },
			["Pizzapizza|shekzeer"] = { 0, 1, -3, 286 },
		},
	},
}

