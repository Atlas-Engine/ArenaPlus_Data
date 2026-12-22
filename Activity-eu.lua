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
	built = 1797926423,
	builtText = "2026-12-22 03:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Karnex|shekzeer"] = { 2, 3, 3, 346 },
			["Madaurmada|shekzeer"] = { 2, 2, 9, 346 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["ßonnießlue|shekzeer"] = { 23, 9, -13, 463 },
			["Gavno|shekzeer"] = { 15, 8, -12, 463 },
			["Jakamaestro|shekzeer"] = { 10, 11, -64, 536 },
			["Madaurmada|shekzeer"] = { 4, 12, -68, 346 },
			["Biggestegoeu|shekzeer"] = { 8, 5, -4, 512 },
			["Chakrasan|shekzeer"] = { 4, 3, 48, 689 },
			["Karnex|shekzeer"] = { 2, 5, -11, 346 },
			["Mythrugun|garalon"] = { 4, 3, 29, 615 },
			["Savexx|shekzeer"] = { 4, 3, 35, 656 },
			["Tsukuyommi|garalon"] = { 4, 3, 29, 619 },
			["Rp|shekzeer"] = { 4, 2, 13, 720 },
			["Derxibro|shekzeer"] = { 2, 3, -2, 452 },
			["Holyknightlx|shekzeer"] = { 3, 2, 21, 500 },
			["Roels|shekzeer"] = { 3, 2, 13, 500 },
			["Cavitonnee|everlook"] = { 2, 2, -14, 595 },
			["Fiftyzen|everlook"] = { 2, 2, -14, 593 },
			["Jakamoto|shekzeer"] = { 2, 2, 5, 473 },
			["Parkettaszeg|shekzeer"] = { 0, 4, -59, 706 },
			["Ròèls|shekzeer"] = { 0, 4, -69, 706 },
			["Seera|shekzeer"] = { 1, 3, 17, 683 },
			["Madapasaax|shekzeer"] = { 3, 0, 13, 706 },
			["Straviouse|hoptallus"] = { 0, 2, -11, 526 },
			["Pizzapizza|shekzeer"] = { 0, 1, -3, 526 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["ßonnießlue|shekzeer"] = { 23, 9, -13, 463 },
			["Gavno|shekzeer"] = { 15, 8, -12, 463 },
			["Jakamaestro|shekzeer"] = { 10, 11, -64, 536 },
			["Madaurmada|shekzeer"] = { 5, 12, -67, 346 },
			["Savexx|shekzeer"] = { 4, 12, -10, 656 },
			["Biggestegoeu|shekzeer"] = { 8, 5, -4, 512 },
			["Madapasaax|shekzeer"] = { 11, 0, 52, 706 },
			["Derxibro|shekzeer"] = { 3, 6, -19, 452 },
			["Karnex|shekzeer"] = { 3, 6, -11, 346 },
			["Chakrasan|shekzeer"] = { 4, 3, 48, 689 },
			["Mythrugun|garalon"] = { 4, 3, 29, 615 },
			["Tsukuyommi|garalon"] = { 4, 3, 29, 619 },
			["Rp|shekzeer"] = { 4, 2, 13, 720 },
			["Holyknightlx|shekzeer"] = { 3, 2, 21, 500 },
			["Roels|shekzeer"] = { 3, 2, 13, 500 },
			["Talbyfirst|shekzeer"] = { 0, 5, -22, 881 },
			["Cavitonnee|everlook"] = { 2, 2, -14, 595 },
			["Fiftyzen|everlook"] = { 2, 2, -14, 593 },
			["Jakamoto|shekzeer"] = { 2, 2, 5, 473 },
			["Parkettaszeg|shekzeer"] = { 0, 4, -59, 706 },
			["Ròèls|shekzeer"] = { 0, 4, -69, 706 },
			["Seera|shekzeer"] = { 1, 3, 17, 683 },
			["Sofear|everlook"] = { 0, 4, -21, 886 },
			["Struviouse|hoptallus"] = { 0, 4, 0, 759 },
			["Taillung|shekzeer"] = { 4, 0, 21, 850 },
			["Straviouse|hoptallus"] = { 0, 2, -11, 526 },
			["Goagil|shekzeer"] = { 1, 0, 10, 999 },
			["Pizzapizza|shekzeer"] = { 0, 1, -3, 526 },
		},
	},
}

