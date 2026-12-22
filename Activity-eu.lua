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
	built = 1797955225,
	builtText = "2026-12-22 11:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["ßonnießlue|shekzeer"] = { 23, 9, -13, 943 },
			["Gavno|shekzeer"] = { 15, 8, -12, 943 },
			["Jakamaestro|shekzeer"] = { 10, 11, -64, 1016 },
			["Madaurmada|shekzeer"] = { 5, 12, -67, 826 },
			["Savexx|shekzeer"] = { 4, 12, -10, 1136 },
			["Biggestegoeu|shekzeer"] = { 8, 5, -4, 992 },
			["Madapasaax|shekzeer"] = { 11, 0, 52, 1186 },
			["Derxibro|shekzeer"] = { 3, 6, -19, 932 },
			["Karnex|shekzeer"] = { 3, 6, -11, 826 },
			["Chakrasan|shekzeer"] = { 4, 3, 48, 1169 },
			["Mythrugun|garalon"] = { 4, 3, 29, 1095 },
			["Tsukuyommi|garalon"] = { 4, 3, 29, 1099 },
			["Rp|shekzeer"] = { 4, 2, 13, 1200 },
			["Holyknightlx|shekzeer"] = { 3, 2, 21, 980 },
			["Roels|shekzeer"] = { 3, 2, 13, 980 },
			["Talbyfirst|shekzeer"] = { 0, 5, -22, 1361 },
			["Cavitonnee|everlook"] = { 2, 2, -14, 1075 },
			["Fiftyzen|everlook"] = { 2, 2, -14, 1073 },
			["Jakamoto|shekzeer"] = { 2, 2, 5, 953 },
			["Parkettaszeg|shekzeer"] = { 0, 4, -59, 1186 },
			["Ròèls|shekzeer"] = { 0, 4, -69, 1186 },
			["Seera|shekzeer"] = { 1, 3, 17, 1163 },
			["Sofear|everlook"] = { 0, 4, -21, 1366 },
			["Struviouse|hoptallus"] = { 0, 4, 0, 1239 },
			["Taillung|shekzeer"] = { 4, 0, 21, 1330 },
			["Straviouse|hoptallus"] = { 0, 2, -11, 1006 },
			["Pizzapizza|shekzeer"] = { 0, 1, -3, 1006 },
		},
	},
}

