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
	built = 1797937225,
	builtText = "2026-12-22 06:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["ßonnießlue|shekzeer"] = { 17, 8, -13, 643 },
			["Gavno|shekzeer"] = { 15, 8, -12, 643 },
			["Madaurmada|shekzeer"] = { 4, 12, -68, 526 },
			["Jakamaestro|shekzeer"] = { 4, 10, -74, 716 },
			["Biggestegoeu|shekzeer"] = { 8, 5, -4, 692 },
			["Derxibro|shekzeer"] = { 2, 3, -2, 632 },
			["Holyknightlx|shekzeer"] = { 3, 2, 21, 680 },
			["Karnex|shekzeer"] = { 2, 3, 3, 526 },
			["Roels|shekzeer"] = { 3, 2, 13, 680 },
			["Jakamoto|shekzeer"] = { 2, 2, 5, 653 },
			["Straviouse|hoptallus"] = { 0, 2, -11, 706 },
			["Pizzapizza|shekzeer"] = { 0, 1, -3, 706 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["ßonnießlue|shekzeer"] = { 23, 9, -13, 643 },
			["Gavno|shekzeer"] = { 15, 8, -12, 643 },
			["Jakamaestro|shekzeer"] = { 10, 11, -64, 716 },
			["Madaurmada|shekzeer"] = { 5, 12, -67, 526 },
			["Savexx|shekzeer"] = { 4, 12, -10, 836 },
			["Biggestegoeu|shekzeer"] = { 8, 5, -4, 692 },
			["Madapasaax|shekzeer"] = { 11, 0, 52, 886 },
			["Derxibro|shekzeer"] = { 3, 6, -19, 632 },
			["Karnex|shekzeer"] = { 3, 6, -11, 526 },
			["Chakrasan|shekzeer"] = { 4, 3, 48, 869 },
			["Mythrugun|garalon"] = { 4, 3, 29, 795 },
			["Tsukuyommi|garalon"] = { 4, 3, 29, 799 },
			["Rp|shekzeer"] = { 4, 2, 13, 900 },
			["Holyknightlx|shekzeer"] = { 3, 2, 21, 680 },
			["Roels|shekzeer"] = { 3, 2, 13, 680 },
			["Talbyfirst|shekzeer"] = { 0, 5, -22, 1061 },
			["Cavitonnee|everlook"] = { 2, 2, -14, 775 },
			["Fiftyzen|everlook"] = { 2, 2, -14, 773 },
			["Jakamoto|shekzeer"] = { 2, 2, 5, 653 },
			["Parkettaszeg|shekzeer"] = { 0, 4, -59, 886 },
			["Ròèls|shekzeer"] = { 0, 4, -69, 886 },
			["Seera|shekzeer"] = { 1, 3, 17, 863 },
			["Sofear|everlook"] = { 0, 4, -21, 1066 },
			["Struviouse|hoptallus"] = { 0, 4, 0, 939 },
			["Taillung|shekzeer"] = { 4, 0, 21, 1030 },
			["Straviouse|hoptallus"] = { 0, 2, -11, 706 },
			["Goagil|shekzeer"] = { 1, 0, 10, 1179 },
			["Pizzapizza|shekzeer"] = { 0, 1, -3, 706 },
		},
	},
}

