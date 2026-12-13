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
	built = 1797184755,
	builtText = "2026-12-13 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Dapqueue|spineshatter"] = { 7, 0, 55, 19 },
			["Dominus|spineshatter"] = { 7, 0, 53, 18 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Dapqueue|spineshatter"] = { 7, 0, 55, 19 },
			["Dominus|spineshatter"] = { 7, 0, 53, 18 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Dapqueue|spineshatter"] = { 7, 0, 55, 19 },
			["Dominus|spineshatter"] = { 7, 0, 53, 18 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dapqueue|spineshatter"] = { 7, 0, 55, 19 },
			["Dominus|spineshatter"] = { 7, 0, 53, 18 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Vemma|spineshatter"] = { 16, 10, 85, 835 },
			["Mblol|spineshatter"] = { 15, 9, -45, 940 },
			["Carrÿ|spineshatter"] = { 12, 10, 24, 1125 },
			["Crymez|thunderstrike"] = { 11, 10, 17, 1055 },
			["Darcula|thunderstrike"] = { 11, 10, 17, 1052 },
			["Darkmid|spineshatter"] = { 7, 8, -65, 1064 },
			["Lôlgroundit|spineshatter"] = { 8, 7, -13, 1187 },
			["Palabola|spineshatter"] = { 8, 7, 8, 1125 },
			["Orcabrina|spineshatter"] = { 3, 9, -22, 979 },
			["Skullords|spineshatter"] = { 3, 9, -54, 1125 },
			["Sustanøn|spineshatter"] = { 3, 9, -22, 982 },
			["Aespo|spineshatter"] = { 9, 2, -22, 1199 },
			["Sunodaix|spineshatter"] = { 9, 2, 43, 1199 },
			["Iggysmalls|spineshatter"] = { 8, 2, 12, 919 },
			["Névermore|spineshatter"] = { 6, 4, -21, 1305 },
			["Riotx|spineshatter"] = { 8, 2, 6, 930 },
			["Crazymonkeyx|spineshatter"] = { 6, 3, -19, 1022 },
			["Dapqueue|spineshatter"] = { 7, 0, 55, 19 },
			["Dominus|spineshatter"] = { 7, 0, 53, 18 },
			["Hanmeimei|spineshatter"] = { 5, 2, 6, 1354 },
			["Itsrng|spineshatter"] = { 6, 1, 58, 1126 },
			["Qusy|spineshatter"] = { 3, 4, -49, 989 },
			["Trongodx|spineshatter"] = { 5, 2, 8, 1353 },
			["Shadowteenx|spineshatter"] = { 5, 1, 19, 945 },
			["Ilovejade|spineshatter"] = { 2, 1, -15, 1106 },
			["Invinciblexx|spineshatter"] = { 2, 1, -15, 1095 },
			["Izabelyrg|spineshatter"] = { 1, 1, -5, 1029 },
			["Warbunnyx|spineshatter"] = { 0, 2, -35, 1372 },
			["Grimroll|thunderstrike"] = { 0, 1, -8, 1067 },
			["Krombopulos|spineshatter"] = { 0, 1, -13, 990 },
			["Proxvostix|spineshatter"] = { 0, 1, -17, 945 },
			["Tenacîty|spineshatter"] = { 0, 1, -18, 945 },
		},
	},
}

