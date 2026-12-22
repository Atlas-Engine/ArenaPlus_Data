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
	built = 1797930021,
	builtText = "2026-12-22 04:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["ßonnießlue|shekzeer"] = { 17, 8, -13, 523 },
			["Gavno|shekzeer"] = { 15, 8, -12, 523 },
			["Madaurmada|shekzeer"] = { 4, 12, -68, 406 },
			["Jakamaestro|shekzeer"] = { 4, 10, -74, 596 },
			["Biggestegoeu|shekzeer"] = { 8, 5, -4, 572 },
			["Mythrugun|garalon"] = { 3, 3, 12, 675 },
			["Tsukuyommi|garalon"] = { 3, 3, 12, 679 },
			["Derxibro|shekzeer"] = { 2, 3, -2, 512 },
			["Holyknightlx|shekzeer"] = { 3, 2, 21, 560 },
			["Karnex|shekzeer"] = { 2, 3, 3, 406 },
			["Roels|shekzeer"] = { 3, 2, 13, 560 },
			["Cavitonnee|everlook"] = { 2, 2, -14, 655 },
			["Fiftyzen|everlook"] = { 2, 2, -14, 653 },
			["Jakamoto|shekzeer"] = { 2, 2, 5, 533 },
			["Savexx|shekzeer"] = { 1, 2, -4, 716 },
			["Straviouse|hoptallus"] = { 0, 2, -11, 586 },
			["Pizzapizza|shekzeer"] = { 0, 1, -3, 586 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["ßonnießlue|shekzeer"] = { 23, 9, -13, 523 },
			["Gavno|shekzeer"] = { 15, 8, -12, 523 },
			["Jakamaestro|shekzeer"] = { 10, 11, -64, 596 },
			["Madaurmada|shekzeer"] = { 5, 12, -67, 406 },
			["Savexx|shekzeer"] = { 4, 12, -10, 716 },
			["Biggestegoeu|shekzeer"] = { 8, 5, -4, 572 },
			["Madapasaax|shekzeer"] = { 11, 0, 52, 766 },
			["Derxibro|shekzeer"] = { 3, 6, -19, 512 },
			["Karnex|shekzeer"] = { 3, 6, -11, 406 },
			["Chakrasan|shekzeer"] = { 4, 3, 48, 749 },
			["Mythrugun|garalon"] = { 4, 3, 29, 675 },
			["Tsukuyommi|garalon"] = { 4, 3, 29, 679 },
			["Rp|shekzeer"] = { 4, 2, 13, 780 },
			["Holyknightlx|shekzeer"] = { 3, 2, 21, 560 },
			["Roels|shekzeer"] = { 3, 2, 13, 560 },
			["Talbyfirst|shekzeer"] = { 0, 5, -22, 941 },
			["Cavitonnee|everlook"] = { 2, 2, -14, 655 },
			["Fiftyzen|everlook"] = { 2, 2, -14, 653 },
			["Jakamoto|shekzeer"] = { 2, 2, 5, 533 },
			["Parkettaszeg|shekzeer"] = { 0, 4, -59, 766 },
			["Ròèls|shekzeer"] = { 0, 4, -69, 766 },
			["Seera|shekzeer"] = { 1, 3, 17, 743 },
			["Sofear|everlook"] = { 0, 4, -21, 946 },
			["Struviouse|hoptallus"] = { 0, 4, 0, 819 },
			["Taillung|shekzeer"] = { 4, 0, 21, 910 },
			["Straviouse|hoptallus"] = { 0, 2, -11, 586 },
			["Goagil|shekzeer"] = { 1, 0, 10, 1059 },
			["Pizzapizza|shekzeer"] = { 0, 1, -3, 586 },
		},
	},
}

