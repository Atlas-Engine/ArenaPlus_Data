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
	built = 1797263912,
	builtText = "2026-12-14 10:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 21, 20, -18, 531 },
			["Quirkydomes|dreamscythe"] = { 13, 20, -60, 458 },
			["Notwzbx|dreamscythe"] = { 6, 5, -8, 711 },
			["Gzlol|dreamscythe"] = { 6, 4, 17, 711 },
			["Rmbrain|nightslayer"] = { 7, 3, -29, 711 },
			["Peacemanx|nightslayer"] = { 6, 2, -40, 717 },
			["Ryanin|dreamscythe"] = { 4, 2, -5, 497 },
			["Doobmaxtwo|nightslayer"] = { 2, 1, -16, 705 },
			["Triylz|nightslayer"] = { 2, 1, -18, 531 },
			["Xczv|dreamscythe"] = { 2, 1, 2, 531 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 21, 20, -18, 531 },
			["Quirkydomes|dreamscythe"] = { 13, 20, -60, 458 },
			["Ryanin|dreamscythe"] = { 19, 10, 20, 497 },
			["Gzlol|dreamscythe"] = { 15, 8, 27, 711 },
			["Dillytree|dreamscythe"] = { 8, 5, 15, 769 },
			["Notwzbx|dreamscythe"] = { 8, 5, 8, 711 },
			["Peacemanx|nightslayer"] = { 7, 3, -57, 717 },
			["Rmbrain|nightslayer"] = { 7, 3, -29, 711 },
			["Willinek|nightslayer"] = { 7, 3, 33, 891 },
			["Spicyarmpits|dreamscythe"] = { 6, 3, 8, 902 },
			["Wzbx|dreamscythe"] = { 6, 3, 40, 891 },
			["Doobmaxtwo|nightslayer"] = { 2, 1, -16, 705 },
			["Triylz|nightslayer"] = { 2, 1, -18, 531 },
			["Xczv|dreamscythe"] = { 2, 1, 2, 531 },
		},
	},
}

