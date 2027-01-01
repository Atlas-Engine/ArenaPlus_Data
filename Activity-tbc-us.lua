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

ns.ACTIVITY_BY_REGION["tbc-us"] = {
	built = 1798793913,
	builtText = "2027-01-01 03:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Shigekazu|nightslayer"] = { 11, 11, 44, 127 },
			["Wílleh|nightslayer"] = { 11, 11, 44, 126 },
			["Gzlol|dreamscythe"] = { 9, 11, -22, 160 },
			["Cream|nightslayer"] = { 15, 2, 30, 132 },
			["Roguedude|nightslayer"] = { 15, 2, 6, 132 },
			["Dugrem|nightslayer"] = { 3, 6, 52, 153 },
			["Swiftys|dreamscythe"] = { 2, 7, -41, 160 },
			["Ujjz|nightslayer"] = { 3, 6, 57, 153 },
			["Möxie|dreamscythe"] = { 1, 2, -4, 111 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 23, 26, -42, 160 },
			["Swiftys|dreamscythe"] = { 20, 18, 14, 160 },
			["Shigekazu|nightslayer"] = { 11, 11, 44, 127 },
			["Wílleh|nightslayer"] = { 11, 11, 44, 126 },
			["Cream|nightslayer"] = { 15, 2, 30, 132 },
			["Roguedude|nightslayer"] = { 15, 2, 6, 132 },
			["Peacemanlol|nightslayer"] = { 9, 1, 39, 340 },
			["Swackedlol|nightslayer"] = { 9, 1, 36, 340 },
			["Dugrem|nightslayer"] = { 3, 6, 52, 153 },
			["Ujjz|nightslayer"] = { 3, 6, 57, 153 },
			["Möxie|dreamscythe"] = { 1, 2, -4, 111 },
			["Suavemate|nightslayer"] = { 0, 3, -48, 326 },
			["Wwmmwwmmwwmm|nightslayer"] = { 0, 3, 0, 326 },
			["Grapesøda|nightslayer"] = { 1, 0, 6, 304 },
			["Mägèbrø|nightslayer"] = { 1, 0, 3, 303 },
			["Pae|nightslayer"] = { 1, 0, 12, 206 },
			["Pz|nightslayer"] = { 1, 0, 12, 206 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 25, 28, -22, 160 },
			["Swiftys|dreamscythe"] = { 22, 22, 30, 160 },
			["Shigekazu|nightslayer"] = { 13, 12, 44, 127 },
			["Wílleh|nightslayer"] = { 13, 12, 44, 126 },
			["Morepower|nightslayer"] = { 8, 11, -15, 440 },
			["Cream|nightslayer"] = { 15, 2, 30, 132 },
			["Roguedude|nightslayer"] = { 15, 2, 6, 132 },
			["Peacemanlol|nightslayer"] = { 9, 1, 39, 340 },
			["Swackedlol|nightslayer"] = { 9, 1, 36, 340 },
			["Yodead|nightslayer"] = { 8, 2, 23, 440 },
			["Dugrem|nightslayer"] = { 3, 6, 52, 153 },
			["Ujjz|nightslayer"] = { 3, 6, 57, 153 },
			["Varedis|dreamscythe"] = { 3, 6, 0, 405 },
			["Xpectdeath|nightslayer"] = { 0, 9, -62, 532 },
			["Indoorcow|nightslayer"] = { 6, 2, -11, 502 },
			["Onfarm|nightslayer"] = { 6, 2, 56, 503 },
			["Criptonx|nightslayer"] = { 6, 0, 32, 613 },
			["Wetdreamlol|nightslayer"] = { 6, 0, 27, 569 },
			["Möxie|dreamscythe"] = { 1, 2, -4, 111 },
			["Suavemate|nightslayer"] = { 0, 3, -48, 326 },
			["Wwmmwwmmwwmm|nightslayer"] = { 0, 3, 0, 326 },
			["Grapesøda|nightslayer"] = { 1, 0, 6, 304 },
			["Mägèbrø|nightslayer"] = { 1, 0, 3, 303 },
			["Pae|nightslayer"] = { 1, 0, 12, 206 },
			["Pz|nightslayer"] = { 1, 0, 12, 206 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 32, 34, -12, 160 },
			["Swiftys|dreamscythe"] = { 22, 22, 30, 160 },
			["Couchman|dreamscythe"] = { 15, 11, -37, 1434 },
			["Shigekazu|nightslayer"] = { 13, 12, 44, 127 },
			["Wílleh|nightslayer"] = { 13, 12, 44, 126 },
			["Lsj|nightslayer"] = { 12, 11, 66, 1420 },
			["Morepower|nightslayer"] = { 8, 11, -15, 440 },
			["Cream|nightslayer"] = { 15, 2, 30, 132 },
			["Möxie|dreamscythe"] = { 9, 8, 7, 111 },
			["Roguedude|nightslayer"] = { 15, 2, 6, 132 },
			["Peacemanlol|nightslayer"] = { 9, 1, 39, 340 },
			["Swackedlol|nightslayer"] = { 9, 1, 36, 340 },
			["Yodead|nightslayer"] = { 8, 2, 23, 440 },
			["Dugrem|nightslayer"] = { 3, 6, 52, 153 },
			["Ujjz|nightslayer"] = { 3, 6, 57, 153 },
			["Varedis|dreamscythe"] = { 3, 6, 0, 405 },
			["Xpectdeath|nightslayer"] = { 0, 9, -62, 532 },
			["Indoorcow|nightslayer"] = { 6, 2, -11, 502 },
			["Onfarm|nightslayer"] = { 6, 2, 56, 503 },
			["Criptonx|nightslayer"] = { 6, 0, 32, 613 },
			["Wetdreamlol|nightslayer"] = { 6, 0, 27, 569 },
			["Suavemate|nightslayer"] = { 0, 3, -48, 326 },
			["Wwmmwwmmwwmm|nightslayer"] = { 0, 3, 0, 326 },
			["Grapesøda|nightslayer"] = { 1, 0, 6, 304 },
			["Mägèbrø|nightslayer"] = { 1, 0, 3, 303 },
			["Pae|nightslayer"] = { 1, 0, 12, 206 },
			["Pz|nightslayer"] = { 1, 0, 12, 206 },
		},
	},
}

