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
	built = 1797231514,
	builtText = "2026-12-14 01:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 20, 18, -15, 89 },
			["Quirkydomes|dreamscythe"] = { 11, 16, -66, 171 },
			["Notwzbx|dreamscythe"] = { 6, 5, -8, 171 },
			["Gzlol|dreamscythe"] = { 6, 4, 17, 171 },
			["Rmbrain|nightslayer"] = { 7, 3, -29, 171 },
			["Peacemanx|nightslayer"] = { 6, 2, -40, 177 },
			["Doobmaxtwo|nightslayer"] = { 2, 1, -16, 165 },
			["Triylz|nightslayer"] = { 2, 0, 4, 171 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 20, 18, -15, 89 },
			["Quirkydomes|dreamscythe"] = { 11, 16, -66, 171 },
			["Gzlol|dreamscythe"] = { 15, 8, 27, 171 },
			["Ryanin|dreamscythe"] = { 15, 8, 25, 218 },
			["Dillytree|dreamscythe"] = { 8, 5, 15, 229 },
			["Notwzbx|dreamscythe"] = { 8, 5, 8, 171 },
			["Peacemanx|nightslayer"] = { 7, 3, -57, 177 },
			["Rmbrain|nightslayer"] = { 7, 3, -29, 171 },
			["Willinek|nightslayer"] = { 7, 3, 33, 351 },
			["Wzbx|dreamscythe"] = { 6, 3, 40, 351 },
			["Doobmaxtwo|nightslayer"] = { 2, 1, -16, 165 },
			["Triylz|nightslayer"] = { 2, 0, 4, 171 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 20, 18, -15, 89 },
			["Quirkydomes|dreamscythe"] = { 11, 16, -66, 171 },
			["Gzlol|dreamscythe"] = { 15, 8, 27, 171 },
			["Ryanin|dreamscythe"] = { 15, 8, 25, 218 },
			["Dillytree|dreamscythe"] = { 8, 5, 15, 229 },
			["Notwzbx|dreamscythe"] = { 8, 5, 8, 171 },
			["Peacemanx|nightslayer"] = { 7, 3, -57, 177 },
			["Rmbrain|nightslayer"] = { 7, 3, -29, 171 },
			["Willinek|nightslayer"] = { 7, 3, 33, 351 },
			["Spicyarmpits|dreamscythe"] = { 6, 3, 8, 363 },
			["Wzbx|dreamscythe"] = { 6, 3, 40, 351 },
			["Doobmaxtwo|nightslayer"] = { 2, 1, -16, 165 },
			["Triylz|nightslayer"] = { 2, 0, 4, 171 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 36, 13, 77, 171 },
			["Dillytree|dreamscythe"] = { 29, 10, 105, 229 },
			["Grazmelkan|dreamscythe"] = { 20, 18, -15, 89 },
			["Quirkydomes|dreamscythe"] = { 11, 16, -66, 171 },
			["Stunlockshot|nightslayer"] = { 16, 11, 22, 1300 },
			["Ryanin|dreamscythe"] = { 15, 8, 25, 218 },
			["Notwzbx|dreamscythe"] = { 8, 5, 8, 171 },
			["Peacemanx|nightslayer"] = { 7, 3, -57, 177 },
			["Rmbrain|nightslayer"] = { 7, 3, -29, 171 },
			["Willinek|nightslayer"] = { 7, 3, 33, 351 },
			["Spicyarmpits|dreamscythe"] = { 6, 3, 8, 363 },
			["Wzbx|dreamscythe"] = { 6, 3, 40, 351 },
			["Doobmaxtwo|nightslayer"] = { 2, 1, -16, 165 },
			["Shigekazu|nightslayer"] = { 2, 1, -17, 1438 },
			["Wílleh|nightslayer"] = { 2, 1, -17, 1438 },
			["Triylz|nightslayer"] = { 2, 0, 4, 171 },
		},
	},
}

