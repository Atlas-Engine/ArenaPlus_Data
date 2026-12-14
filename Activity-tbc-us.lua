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
	built = 1797235118,
	builtText = "2026-12-14 02:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 4, 2, -5, 17 },
			["Grazmelkan|dreamscythe"] = { 1, 2, -3, 51 },
			["Quirkydomes|dreamscythe"] = { 1, 2, 2, 51 },
			["Xczv|dreamscythe"] = { 2, 1, 2, 51 },
			["Triylz|nightslayer"] = { 0, 1, -22, 51 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 6, 2, 31, 51 },
			["Ryanin|dreamscythe"] = { 4, 2, -5, 17 },
			["Quirkydomes|dreamscythe"] = { 1, 2, 2, 51 },
			["Xczv|dreamscythe"] = { 2, 1, 2, 51 },
			["Triylz|nightslayer"] = { 0, 1, -22, 51 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 21, 20, -18, 51 },
			["Quirkydomes|dreamscythe"] = { 12, 18, -64, 51 },
			["Ryanin|dreamscythe"] = { 10, 6, 11, 17 },
			["Dillytree|dreamscythe"] = { 6, 5, -1, 289 },
			["Notwzbx|dreamscythe"] = { 6, 5, -8, 231 },
			["Gzlol|dreamscythe"] = { 6, 4, 17, 231 },
			["Peacemanx|nightslayer"] = { 7, 3, -57, 237 },
			["Rmbrain|nightslayer"] = { 7, 3, -29, 231 },
			["Doobmaxtwo|nightslayer"] = { 2, 1, -16, 225 },
			["Triylz|nightslayer"] = { 2, 1, -18, 51 },
			["Xczv|dreamscythe"] = { 2, 1, 2, 51 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 21, 20, -18, 51 },
			["Quirkydomes|dreamscythe"] = { 12, 18, -64, 51 },
			["Ryanin|dreamscythe"] = { 19, 10, 20, 17 },
			["Gzlol|dreamscythe"] = { 15, 8, 27, 231 },
			["Dillytree|dreamscythe"] = { 8, 5, 15, 289 },
			["Notwzbx|dreamscythe"] = { 8, 5, 8, 231 },
			["Peacemanx|nightslayer"] = { 7, 3, -57, 237 },
			["Rmbrain|nightslayer"] = { 7, 3, -29, 231 },
			["Willinek|nightslayer"] = { 7, 3, 33, 411 },
			["Spicyarmpits|dreamscythe"] = { 6, 3, 8, 423 },
			["Wzbx|dreamscythe"] = { 6, 3, 40, 411 },
			["Doobmaxtwo|nightslayer"] = { 2, 1, -16, 225 },
			["Triylz|nightslayer"] = { 2, 1, -18, 51 },
			["Xczv|dreamscythe"] = { 2, 1, 2, 51 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 21, 20, -18, 51 },
			["Gzlol|dreamscythe"] = { 23, 10, 53, 231 },
			["Quirkydomes|dreamscythe"] = { 12, 18, -64, 51 },
			["Ryanin|dreamscythe"] = { 19, 10, 20, 17 },
			["Dillytree|dreamscythe"] = { 16, 7, 56, 289 },
			["Stunlockshot|nightslayer"] = { 10, 8, -15, 1360 },
			["Notwzbx|dreamscythe"] = { 8, 5, 8, 231 },
			["Peacemanx|nightslayer"] = { 7, 3, -57, 237 },
			["Rmbrain|nightslayer"] = { 7, 3, -29, 231 },
			["Willinek|nightslayer"] = { 7, 3, 33, 411 },
			["Spicyarmpits|dreamscythe"] = { 6, 3, 8, 423 },
			["Wzbx|dreamscythe"] = { 6, 3, 40, 411 },
			["Doobmaxtwo|nightslayer"] = { 2, 1, -16, 225 },
			["Triylz|nightslayer"] = { 2, 1, -18, 51 },
			["Xczv|dreamscythe"] = { 2, 1, 2, 51 },
		},
	},
}

