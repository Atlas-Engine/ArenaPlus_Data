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
	built = 1797217112,
	builtText = "2026-12-13 09:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Peacemanx|nightslayer"] = { 1, 1, -17, 32 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 9, 4, 10, 111 },
			["Ryanin|dreamscythe"] = { 9, 4, 9, 111 },
			["Willinek|nightslayer"] = { 7, 3, 33, 111 },
			["Spicyarmpits|dreamscythe"] = { 6, 3, 8, 122 },
			["Wzbx|dreamscythe"] = { 6, 3, 40, 111 },
			["Dillytree|dreamscythe"] = { 2, 0, 16, 111 },
			["Notwzbx|dreamscythe"] = { 2, 0, 16, 111 },
			["Peacemanx|nightslayer"] = { 1, 1, -17, 32 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 9, 4, 10, 111 },
			["Ryanin|dreamscythe"] = { 9, 4, 9, 111 },
			["Willinek|nightslayer"] = { 7, 3, 33, 111 },
			["Spicyarmpits|dreamscythe"] = { 6, 3, 8, 122 },
			["Wzbx|dreamscythe"] = { 6, 3, 40, 111 },
			["Dillytree|dreamscythe"] = { 2, 0, 16, 111 },
			["Notwzbx|dreamscythe"] = { 2, 0, 16, 111 },
			["Peacemanx|nightslayer"] = { 1, 1, -17, 32 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 9, 4, 10, 111 },
			["Ryanin|dreamscythe"] = { 9, 4, 9, 111 },
			["Willinek|nightslayer"] = { 7, 3, 33, 111 },
			["Spicyarmpits|dreamscythe"] = { 6, 3, 8, 122 },
			["Wzbx|dreamscythe"] = { 6, 3, 40, 111 },
			["Dillytree|dreamscythe"] = { 2, 0, 16, 111 },
			["Notwzbx|dreamscythe"] = { 2, 0, 16, 111 },
			["Peacemanx|nightslayer"] = { 1, 1, -17, 32 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 38, 9, 90, 111 },
			["Dillytree|dreamscythe"] = { 23, 5, 106, 111 },
			["Stunlockshot|nightslayer"] = { 16, 11, 22, 1060 },
			["Ryanin|dreamscythe"] = { 9, 4, 9, 111 },
			["Willinek|nightslayer"] = { 7, 3, 33, 111 },
			["Spicyarmpits|dreamscythe"] = { 6, 3, 8, 122 },
			["Wzbx|dreamscythe"] = { 6, 3, 40, 111 },
			["Shigekazu|nightslayer"] = { 2, 1, -17, 1198 },
			["Wílleh|nightslayer"] = { 2, 1, -17, 1198 },
			["Notwzbx|dreamscythe"] = { 2, 0, 16, 111 },
			["Peacemanx|nightslayer"] = { 1, 1, -17, 32 },
		},
	},
}

