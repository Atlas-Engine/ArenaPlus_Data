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
	built = 1797224313,
	builtText = "2026-12-13 11:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 15, 18, -49, 51 },
			["Quirkydomes|dreamscythe"] = { 11, 16, -66, 51 },
			["Notwzbx|dreamscythe"] = { 6, 5, -8, 51 },
			["Gzlol|dreamscythe"] = { 6, 4, 17, 51 },
			["Rmbrain|nightslayer"] = { 7, 3, -29, 51 },
			["Peacemanx|nightslayer"] = { 6, 2, -40, 57 },
			["Doobmaxtwo|nightslayer"] = { 2, 1, -16, 45 },
			["Triylz|nightslayer"] = { 2, 0, 4, 51 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 15, 18, -49, 51 },
			["Quirkydomes|dreamscythe"] = { 11, 16, -66, 51 },
			["Dillytree|dreamscythe"] = { 6, 5, -1, 109 },
			["Notwzbx|dreamscythe"] = { 6, 5, -8, 51 },
			["Gzlol|dreamscythe"] = { 6, 4, 17, 51 },
			["Peacemanx|nightslayer"] = { 7, 3, -57, 57 },
			["Rmbrain|nightslayer"] = { 7, 3, -29, 51 },
			["Ryanin|dreamscythe"] = { 6, 4, 16, 98 },
			["Doobmaxtwo|nightslayer"] = { 2, 1, -16, 45 },
			["Triylz|nightslayer"] = { 2, 0, 4, 51 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 15, 18, -49, 51 },
			["Quirkydomes|dreamscythe"] = { 11, 16, -66, 51 },
			["Gzlol|dreamscythe"] = { 15, 8, 27, 51 },
			["Ryanin|dreamscythe"] = { 15, 8, 25, 98 },
			["Dillytree|dreamscythe"] = { 8, 5, 15, 109 },
			["Notwzbx|dreamscythe"] = { 8, 5, 8, 51 },
			["Peacemanx|nightslayer"] = { 7, 3, -57, 57 },
			["Rmbrain|nightslayer"] = { 7, 3, -29, 51 },
			["Willinek|nightslayer"] = { 7, 3, 33, 231 },
			["Spicyarmpits|dreamscythe"] = { 6, 3, 8, 242 },
			["Wzbx|dreamscythe"] = { 6, 3, 40, 231 },
			["Doobmaxtwo|nightslayer"] = { 2, 1, -16, 45 },
			["Triylz|nightslayer"] = { 2, 0, 4, 51 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 15, 18, -49, 51 },
			["Quirkydomes|dreamscythe"] = { 11, 16, -66, 51 },
			["Gzlol|dreamscythe"] = { 15, 8, 27, 51 },
			["Ryanin|dreamscythe"] = { 15, 8, 25, 98 },
			["Dillytree|dreamscythe"] = { 8, 5, 15, 109 },
			["Notwzbx|dreamscythe"] = { 8, 5, 8, 51 },
			["Peacemanx|nightslayer"] = { 7, 3, -57, 57 },
			["Rmbrain|nightslayer"] = { 7, 3, -29, 51 },
			["Willinek|nightslayer"] = { 7, 3, 33, 231 },
			["Spicyarmpits|dreamscythe"] = { 6, 3, 8, 242 },
			["Wzbx|dreamscythe"] = { 6, 3, 40, 231 },
			["Doobmaxtwo|nightslayer"] = { 2, 1, -16, 45 },
			["Triylz|nightslayer"] = { 2, 0, 4, 51 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 36, 13, 77, 51 },
			["Dillytree|dreamscythe"] = { 29, 10, 105, 109 },
			["Grazmelkan|dreamscythe"] = { 15, 18, -49, 51 },
			["Quirkydomes|dreamscythe"] = { 11, 16, -66, 51 },
			["Stunlockshot|nightslayer"] = { 16, 11, 22, 1180 },
			["Ryanin|dreamscythe"] = { 15, 8, 25, 98 },
			["Notwzbx|dreamscythe"] = { 8, 5, 8, 51 },
			["Peacemanx|nightslayer"] = { 7, 3, -57, 57 },
			["Rmbrain|nightslayer"] = { 7, 3, -29, 51 },
			["Willinek|nightslayer"] = { 7, 3, 33, 231 },
			["Spicyarmpits|dreamscythe"] = { 6, 3, 8, 242 },
			["Wzbx|dreamscythe"] = { 6, 3, 40, 231 },
			["Doobmaxtwo|nightslayer"] = { 2, 1, -16, 45 },
			["Shigekazu|nightslayer"] = { 2, 1, -17, 1318 },
			["Wílleh|nightslayer"] = { 2, 1, -17, 1318 },
			["Triylz|nightslayer"] = { 2, 0, 4, 51 },
		},
	},
}

