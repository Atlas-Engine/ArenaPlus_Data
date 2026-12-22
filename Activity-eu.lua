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
	built = 1797958823,
	builtText = "2026-12-22 12:00 PM",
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
			["ßonnießlue|shekzeer"] = { 23, 9, -13, 1003 },
			["Gavno|shekzeer"] = { 15, 8, -12, 1003 },
			["Jakamaestro|shekzeer"] = { 10, 11, -64, 1076 },
			["Madaurmada|shekzeer"] = { 5, 12, -67, 886 },
			["Savexx|shekzeer"] = { 4, 12, -10, 1196 },
			["Biggestegoeu|shekzeer"] = { 8, 5, -4, 1052 },
			["Madapasaax|shekzeer"] = { 11, 0, 52, 1246 },
			["Derxibro|shekzeer"] = { 3, 6, -19, 992 },
			["Karnex|shekzeer"] = { 3, 6, -11, 886 },
			["Chakrasan|shekzeer"] = { 4, 3, 48, 1229 },
			["Mythrugun|garalon"] = { 4, 3, 29, 1155 },
			["Tsukuyommi|garalon"] = { 4, 3, 29, 1159 },
			["Rp|shekzeer"] = { 4, 2, 13, 1260 },
			["Holyknightlx|shekzeer"] = { 3, 2, 21, 1040 },
			["Roels|shekzeer"] = { 3, 2, 13, 1040 },
			["Talbyfirst|shekzeer"] = { 0, 5, -22, 1421 },
			["Cavitonnee|everlook"] = { 2, 2, -14, 1135 },
			["Fiftyzen|everlook"] = { 2, 2, -14, 1133 },
			["Jakamoto|shekzeer"] = { 2, 2, 5, 1013 },
			["Parkettaszeg|shekzeer"] = { 0, 4, -59, 1246 },
			["Ròèls|shekzeer"] = { 0, 4, -69, 1246 },
			["Seera|shekzeer"] = { 1, 3, 17, 1223 },
			["Sofear|everlook"] = { 0, 4, -21, 1426 },
			["Struviouse|hoptallus"] = { 0, 4, 0, 1299 },
			["Taillung|shekzeer"] = { 4, 0, 21, 1390 },
			["Straviouse|hoptallus"] = { 0, 2, -11, 1066 },
			["Pizzapizza|shekzeer"] = { 0, 1, -3, 1066 },
		},
	},
}

