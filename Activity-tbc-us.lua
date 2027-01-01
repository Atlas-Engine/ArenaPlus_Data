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
	built = 1798797512,
	builtText = "2027-01-01 04:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 1, 2, -11, 40 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 1, 2, -11, 40 },
			["Möxie|dreamscythe"] = { 1, 2, -4, 171 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 10, 13, -33, 40 },
			["Shigekazu|nightslayer"] = { 11, 11, 44, 187 },
			["Wílleh|nightslayer"] = { 11, 11, 44, 186 },
			["Swiftys|dreamscythe"] = { 9, 11, -10, 220 },
			["Cream|nightslayer"] = { 15, 2, 30, 192 },
			["Roguedude|nightslayer"] = { 15, 2, 6, 192 },
			["Dugrem|nightslayer"] = { 3, 6, 52, 213 },
			["Ujjz|nightslayer"] = { 3, 6, 57, 213 },
			["Möxie|dreamscythe"] = { 1, 2, -4, 171 },
			["Pae|nightslayer"] = { 1, 0, 12, 266 },
			["Pz|nightslayer"] = { 1, 0, 12, 266 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 26, 30, -33, 40 },
			["Swiftys|dreamscythe"] = { 22, 22, 30, 220 },
			["Shigekazu|nightslayer"] = { 13, 12, 44, 187 },
			["Wílleh|nightslayer"] = { 13, 12, 44, 186 },
			["Morepower|nightslayer"] = { 8, 11, -15, 500 },
			["Cream|nightslayer"] = { 15, 2, 30, 192 },
			["Roguedude|nightslayer"] = { 15, 2, 6, 192 },
			["Peacemanlol|nightslayer"] = { 9, 1, 39, 400 },
			["Swackedlol|nightslayer"] = { 9, 1, 36, 400 },
			["Yodead|nightslayer"] = { 8, 2, 23, 500 },
			["Dugrem|nightslayer"] = { 3, 6, 52, 213 },
			["Ujjz|nightslayer"] = { 3, 6, 57, 213 },
			["Varedis|dreamscythe"] = { 3, 6, 0, 465 },
			["Xpectdeath|nightslayer"] = { 0, 9, -62, 592 },
			["Indoorcow|nightslayer"] = { 6, 2, -11, 562 },
			["Onfarm|nightslayer"] = { 6, 2, 56, 563 },
			["Criptonx|nightslayer"] = { 6, 0, 32, 673 },
			["Wetdreamlol|nightslayer"] = { 6, 0, 27, 629 },
			["Möxie|dreamscythe"] = { 1, 2, -4, 171 },
			["Suavemate|nightslayer"] = { 0, 3, -48, 386 },
			["Wwmmwwmmwwmm|nightslayer"] = { 0, 3, 0, 386 },
			["Grapesøda|nightslayer"] = { 1, 0, 6, 364 },
			["Mägèbrø|nightslayer"] = { 1, 0, 3, 363 },
			["Pae|nightslayer"] = { 1, 0, 12, 266 },
			["Pz|nightslayer"] = { 1, 0, 12, 266 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 26, 30, -33, 40 },
			["Swiftys|dreamscythe"] = { 22, 22, 30, 220 },
			["Shigekazu|nightslayer"] = { 13, 12, 44, 187 },
			["Wílleh|nightslayer"] = { 13, 12, 44, 186 },
			["Morepower|nightslayer"] = { 8, 11, -15, 500 },
			["Cream|nightslayer"] = { 15, 2, 30, 192 },
			["Roguedude|nightslayer"] = { 15, 2, 6, 192 },
			["Peacemanlol|nightslayer"] = { 9, 1, 39, 400 },
			["Swackedlol|nightslayer"] = { 9, 1, 36, 400 },
			["Yodead|nightslayer"] = { 8, 2, 23, 500 },
			["Dugrem|nightslayer"] = { 3, 6, 52, 213 },
			["Ujjz|nightslayer"] = { 3, 6, 57, 213 },
			["Varedis|dreamscythe"] = { 3, 6, 0, 465 },
			["Xpectdeath|nightslayer"] = { 0, 9, -62, 592 },
			["Indoorcow|nightslayer"] = { 6, 2, -11, 562 },
			["Onfarm|nightslayer"] = { 6, 2, 56, 563 },
			["Criptonx|nightslayer"] = { 6, 0, 32, 673 },
			["Wetdreamlol|nightslayer"] = { 6, 0, 27, 629 },
			["Möxie|dreamscythe"] = { 1, 2, -4, 171 },
			["Suavemate|nightslayer"] = { 0, 3, -48, 386 },
			["Wwmmwwmmwwmm|nightslayer"] = { 0, 3, 0, 386 },
			["Grapesøda|nightslayer"] = { 1, 0, 6, 364 },
			["Mägèbrø|nightslayer"] = { 1, 0, 3, 363 },
			["Pae|nightslayer"] = { 1, 0, 12, 266 },
			["Pz|nightslayer"] = { 1, 0, 12, 266 },
		},
	},
}

