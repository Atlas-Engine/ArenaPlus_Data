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

ns.ACTIVITY_BY_REGION["tbc-eu"] = {
	built = 1796907560,
	builtText = "2026-12-10 07:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Schurkelade|spineshatter"] = { 1, 1, -19, 145 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Schurkelade|spineshatter"] = { 1, 1, -19, 145 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Schurkelade|spineshatter"] = { 1, 1, -19, 145 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 23, 12, 42, 800 },
			["Kugellblitz|spineshatter"] = { 23, 12, 54, 804 },
			["Skullords|spineshatter"] = { 9, 16, -25, 866 },
			["Forksache|spineshatter"] = { 12, 9, 42, 917 },
			["Nennx|spineshatter"] = { 12, 9, 57, 914 },
			["Orcabrina|spineshatter"] = { 7, 12, -50, 804 },
			["Sustanøn|spineshatter"] = { 7, 12, -50, 804 },
			["Tomatohead|spineshatter"] = { 14, 2, -16, 928 },
			["Hurtie|spineshatter"] = { 10, 5, 32, 825 },
			["Izabelyrg|spineshatter"] = { 7, 8, -50, 908 },
			["Zanven|spineshatter"] = { 10, 5, 32, 825 },
			["Nosoxx|thunderstrike"] = { 7, 6, 20, 952 },
			["Sonickan|thunderstrike"] = { 7, 6, 20, 949 },
			["Darkmid|spineshatter"] = { 10, 2, 56, 927 },
			["Pinkwidow|spineshatter"] = { 7, 5, -20, 928 },
			["Aespo|spineshatter"] = { 5, 6, -110, 930 },
			["Enhbeastx|spineshatter"] = { 3, 6, -31, 943 },
			["Nutcracky|spineshatter"] = { 3, 6, -28, 945 },
			["Panicspank|spineshatter"] = { 3, 5, -34, 1005 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 932 },
			["Milevabog|spineshatter"] = { 0, 3, -42, 1005 },
			["Schurkelade|spineshatter"] = { 1, 1, -19, 145 },
			["Ilovejade|spineshatter"] = { 1, 0, 4, 890 },
			["Invinciblexx|spineshatter"] = { 1, 0, 4, 825 },
		},
	},
}

