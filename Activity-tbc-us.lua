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
	built = 1796734713,
	builtText = "2026-12-08 07:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 12, 6, 46, 220 },
			["Couchman|dreamscythe"] = { 8, 5, 67, 280 },
			["Grazmelkan|dreamscythe"] = { 6, 7, -32, 318 },
			["Quirkydomes|dreamscythe"] = { 6, 7, -33, 318 },
			["Oxwm|dreamscythe"] = { 9, 3, 12, 220 },
			["Tsoding|dreamscythe"] = { 9, 3, 54, 220 },
			["Thundersháft|nightslayer"] = { 3, 4, -9, 350 },
			["Ðade|nightslayer"] = { 3, 3, 2, 220 },
			["Ryanin|dreamscythe"] = { 4, 1, 6, 358 },
			["Floridachico|nightslayer"] = { 2, 1, 11, 332 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 16, 15, -65, 318 },
			["Quirkydomes|dreamscythe"] = { 16, 15, -67, 318 },
			["Gzlol|dreamscythe"] = { 24, 6, 169, 220 },
			["Ryanin|dreamscythe"] = { 14, 1, 60, 358 },
			["Yodead|nightslayer"] = { 12, 3, 83, 458 },
			["Couchman|dreamscythe"] = { 8, 5, 67, 280 },
			["Palapapa|nightslayer"] = { 10, 3, 32, 457 },
			["Oxwm|dreamscythe"] = { 9, 3, 12, 220 },
			["Tsoding|dreamscythe"] = { 9, 3, 54, 220 },
			["Ðade|nightslayer"] = { 5, 6, -27, 220 },
			["Thundersháft|nightslayer"] = { 5, 5, 4, 350 },
			["Kohhan|nightslayer"] = { 6, 3, 2, 517 },
			["Triyl|nightslayer"] = { 6, 3, 2, 523 },
			["Lizzygrey|nightslayer"] = { 5, 2, 14, 561 },
			["Mopz|nightslayer"] = { 5, 2, 14, 555 },
			["Duranabolol|nightslayer"] = { 5, 1, -7, 546 },
			["Floridaboy|nightslayer"] = { 3, 3, -4, 385 },
			["Shigekazu|nightslayer"] = { 1, 5, -64, 463 },
			["Wílleh|nightslayer"] = { 1, 5, -64, 464 },
			["Willinek|nightslayer"] = { 5, 1, 36, 526 },
			["Floridachico|nightslayer"] = { 3, 2, 15, 332 },
			["Gnaw|nightslayer"] = { 2, 0, 0, 627 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 10, 0, 52, 535 },
			["Quirkydomes|dreamscythe"] = { 10, 0, 52, 400 },
			["Spicyarmpits|dreamscythe"] = { 9, 1, 28, 536 },
			["Wzb|dreamscythe"] = { 10, 0, 0, 400 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 34, 16, 106, 220 },
			["Grazmelkan|dreamscythe"] = { 16, 15, -65, 318 },
			["Quirkydomes|dreamscythe"] = { 16, 15, -67, 318 },
			["Ryanin|dreamscythe"] = { 24, 1, 88, 358 },
			["Yodead|nightslayer"] = { 12, 3, 83, 458 },
			["Couchman|dreamscythe"] = { 8, 5, 67, 280 },
			["Palapapa|nightslayer"] = { 10, 3, 32, 457 },
			["Oxwm|dreamscythe"] = { 9, 3, 12, 220 },
			["Tsoding|dreamscythe"] = { 9, 3, 54, 220 },
			["Ðade|nightslayer"] = { 5, 6, -27, 220 },
			["Thundersháft|nightslayer"] = { 5, 5, 4, 350 },
			["Kohhan|nightslayer"] = { 6, 3, 2, 517 },
			["Triyl|nightslayer"] = { 6, 3, 2, 523 },
			["Lizzygrey|nightslayer"] = { 5, 2, 14, 561 },
			["Mopz|nightslayer"] = { 5, 2, 14, 555 },
			["Duranabolol|nightslayer"] = { 5, 1, -7, 546 },
			["Floridaboy|nightslayer"] = { 3, 3, -4, 385 },
			["Shigekazu|nightslayer"] = { 1, 5, -64, 463 },
			["Wílleh|nightslayer"] = { 1, 5, -64, 464 },
			["Willinek|nightslayer"] = { 5, 1, 36, 526 },
			["Floridachico|nightslayer"] = { 3, 2, 15, 332 },
			["Gnaw|nightslayer"] = { 2, 0, 0, 627 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 10, 0, 52, 535 },
			["Quirkydomes|dreamscythe"] = { 10, 0, 52, 400 },
			["Spicyarmpits|dreamscythe"] = { 9, 1, 28, 536 },
			["Wzb|dreamscythe"] = { 10, 0, 0, 400 },
		},
	},
}

