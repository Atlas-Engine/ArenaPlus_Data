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
	built = 1797227913,
	builtText = "2026-12-14 12:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 5, 0, 34, 29 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 20, 18, -15, 29 },
			["Quirkydomes|dreamscythe"] = { 11, 16, -66, 111 },
			["Dillytree|dreamscythe"] = { 6, 5, -1, 169 },
			["Notwzbx|dreamscythe"] = { 6, 5, -8, 111 },
			["Gzlol|dreamscythe"] = { 6, 4, 17, 111 },
			["Rmbrain|nightslayer"] = { 7, 3, -29, 111 },
			["Ryanin|dreamscythe"] = { 6, 4, 16, 158 },
			["Peacemanx|nightslayer"] = { 6, 2, -40, 117 },
			["Doobmaxtwo|nightslayer"] = { 2, 1, -16, 105 },
			["Triylz|nightslayer"] = { 2, 0, 4, 111 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 20, 18, -15, 29 },
			["Quirkydomes|dreamscythe"] = { 11, 16, -66, 111 },
			["Gzlol|dreamscythe"] = { 15, 8, 27, 111 },
			["Ryanin|dreamscythe"] = { 15, 8, 25, 158 },
			["Dillytree|dreamscythe"] = { 8, 5, 15, 169 },
			["Notwzbx|dreamscythe"] = { 8, 5, 8, 111 },
			["Peacemanx|nightslayer"] = { 7, 3, -57, 117 },
			["Rmbrain|nightslayer"] = { 7, 3, -29, 111 },
			["Willinek|nightslayer"] = { 7, 3, 33, 291 },
			["Spicyarmpits|dreamscythe"] = { 6, 3, 8, 302 },
			["Wzbx|dreamscythe"] = { 6, 3, 40, 291 },
			["Doobmaxtwo|nightslayer"] = { 2, 1, -16, 105 },
			["Triylz|nightslayer"] = { 2, 0, 4, 111 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 20, 18, -15, 29 },
			["Quirkydomes|dreamscythe"] = { 11, 16, -66, 111 },
			["Gzlol|dreamscythe"] = { 15, 8, 27, 111 },
			["Ryanin|dreamscythe"] = { 15, 8, 25, 158 },
			["Dillytree|dreamscythe"] = { 8, 5, 15, 169 },
			["Notwzbx|dreamscythe"] = { 8, 5, 8, 111 },
			["Peacemanx|nightslayer"] = { 7, 3, -57, 117 },
			["Rmbrain|nightslayer"] = { 7, 3, -29, 111 },
			["Willinek|nightslayer"] = { 7, 3, 33, 291 },
			["Spicyarmpits|dreamscythe"] = { 6, 3, 8, 302 },
			["Wzbx|dreamscythe"] = { 6, 3, 40, 291 },
			["Doobmaxtwo|nightslayer"] = { 2, 1, -16, 105 },
			["Triylz|nightslayer"] = { 2, 0, 4, 111 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 36, 13, 77, 111 },
			["Dillytree|dreamscythe"] = { 29, 10, 105, 169 },
			["Grazmelkan|dreamscythe"] = { 20, 18, -15, 29 },
			["Quirkydomes|dreamscythe"] = { 11, 16, -66, 111 },
			["Stunlockshot|nightslayer"] = { 16, 11, 22, 1240 },
			["Ryanin|dreamscythe"] = { 15, 8, 25, 158 },
			["Notwzbx|dreamscythe"] = { 8, 5, 8, 111 },
			["Peacemanx|nightslayer"] = { 7, 3, -57, 117 },
			["Rmbrain|nightslayer"] = { 7, 3, -29, 111 },
			["Willinek|nightslayer"] = { 7, 3, 33, 291 },
			["Spicyarmpits|dreamscythe"] = { 6, 3, 8, 302 },
			["Wzbx|dreamscythe"] = { 6, 3, 40, 291 },
			["Doobmaxtwo|nightslayer"] = { 2, 1, -16, 105 },
			["Shigekazu|nightslayer"] = { 2, 1, -17, 1378 },
			["Wílleh|nightslayer"] = { 2, 1, -17, 1378 },
			["Triylz|nightslayer"] = { 2, 0, 4, 111 },
		},
	},
}

