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
	built = 1797134361,
	builtText = "2026-12-12 10:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Vemma|spineshatter"] = { 9, 9, 26, 105 },
			["Mblol|spineshatter"] = { 8, 9, -71, 100 },
			["Orcabrina|spineshatter"] = { 3, 9, -22, 139 },
			["Sustanøn|spineshatter"] = { 3, 9, -22, 142 },
			["Iggysmalls|spineshatter"] = { 8, 1, 29, 79 },
			["Riotx|spineshatter"] = { 8, 1, 23, 90 },
			["Shadowteenx|spineshatter"] = { 5, 1, 19, 105 },
			["Krombopulos|spineshatter"] = { 0, 1, -13, 150 },
			["Proxvostix|spineshatter"] = { 0, 1, -17, 105 },
			["Qusy|spineshatter"] = { 0, 1, -13, 149 },
			["Tenacîty|spineshatter"] = { 0, 1, -18, 105 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 12, 10, 24, 285 },
			["Crymez|thunderstrike"] = { 11, 10, 17, 215 },
			["Darcula|thunderstrike"] = { 11, 10, 17, 212 },
			["Vemma|spineshatter"] = { 9, 9, 26, 105 },
			["Mblol|spineshatter"] = { 8, 9, -71, 100 },
			["Darkmid|spineshatter"] = { 7, 8, -65, 224 },
			["Lôlgroundit|spineshatter"] = { 8, 7, -13, 347 },
			["Palabola|spineshatter"] = { 8, 7, 8, 285 },
			["Orcabrina|spineshatter"] = { 3, 9, -22, 139 },
			["Sustanøn|spineshatter"] = { 3, 9, -22, 142 },
			["Aespo|spineshatter"] = { 9, 2, -22, 359 },
			["Sunodaix|spineshatter"] = { 9, 2, 43, 359 },
			["Iggysmalls|spineshatter"] = { 8, 2, 12, 79 },
			["Riotx|spineshatter"] = { 8, 2, 6, 90 },
			["Crazymonkeyx|spineshatter"] = { 6, 3, -19, 182 },
			["Itsrng|spineshatter"] = { 6, 1, 58, 286 },
			["Qusy|spineshatter"] = { 3, 4, -49, 149 },
			["Shadowteenx|spineshatter"] = { 5, 1, 19, 105 },
			["Skullords|spineshatter"] = { 2, 3, -13, 285 },
			["Ilovejade|spineshatter"] = { 2, 1, -15, 266 },
			["Invinciblexx|spineshatter"] = { 2, 1, -15, 255 },
			["Izabelyrg|spineshatter"] = { 1, 1, -5, 189 },
			["Grimroll|thunderstrike"] = { 0, 1, -8, 227 },
			["Krombopulos|spineshatter"] = { 0, 1, -13, 150 },
			["Proxvostix|spineshatter"] = { 0, 1, -17, 105 },
			["Tenacîty|spineshatter"] = { 0, 1, -18, 105 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Vemma|spineshatter"] = { 17, 9, 106, 105 },
			["Mblol|spineshatter"] = { 16, 9, -39, 100 },
			["Skullords|spineshatter"] = { 13, 12, -42, 285 },
			["Carrÿ|spineshatter"] = { 12, 10, 24, 285 },
			["Crymez|thunderstrike"] = { 11, 10, 17, 215 },
			["Darcula|thunderstrike"] = { 11, 10, 17, 212 },
			["Darkmid|spineshatter"] = { 7, 8, -65, 224 },
			["Lôlgroundit|spineshatter"] = { 8, 7, -13, 347 },
			["Palabola|spineshatter"] = { 8, 7, 8, 285 },
			["Orcabrina|spineshatter"] = { 3, 9, -22, 139 },
			["Sustanøn|spineshatter"] = { 3, 9, -22, 142 },
			["Aespo|spineshatter"] = { 9, 2, -22, 359 },
			["Sunodaix|spineshatter"] = { 9, 2, 43, 359 },
			["Iggysmalls|spineshatter"] = { 8, 2, 12, 79 },
			["Névermore|spineshatter"] = { 6, 4, -21, 465 },
			["Riotx|spineshatter"] = { 8, 2, 6, 90 },
			["Crazymonkeyx|spineshatter"] = { 6, 3, -19, 182 },
			["Hanmeimei|spineshatter"] = { 5, 2, 6, 514 },
			["Itsrng|spineshatter"] = { 6, 1, 58, 286 },
			["Qusy|spineshatter"] = { 3, 4, -49, 149 },
			["Trongodx|spineshatter"] = { 5, 2, 8, 514 },
			["Shadowteenx|spineshatter"] = { 5, 1, 19, 105 },
			["Dapqueue|spineshatter"] = { 0, 5, -38, 610 },
			["Dominus|spineshatter"] = { 0, 5, -41, 608 },
			["Ilovejade|spineshatter"] = { 2, 1, -15, 266 },
			["Invinciblexx|spineshatter"] = { 2, 1, -15, 255 },
			["Izabelyrg|spineshatter"] = { 1, 1, -5, 189 },
			["Warbunnyx|spineshatter"] = { 0, 2, -35, 532 },
			["Grimroll|thunderstrike"] = { 0, 1, -8, 227 },
			["Krombopulos|spineshatter"] = { 0, 1, -13, 150 },
			["Proxvostix|spineshatter"] = { 0, 1, -17, 105 },
			["Tenacîty|spineshatter"] = { 0, 1, -18, 105 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Vemma|spineshatter"] = { 17, 9, 106, 105 },
			["Mblol|spineshatter"] = { 16, 9, -39, 100 },
			["Skullords|spineshatter"] = { 13, 12, -42, 285 },
			["Carrÿ|spineshatter"] = { 12, 10, 24, 285 },
			["Crymez|thunderstrike"] = { 11, 10, 17, 215 },
			["Darcula|thunderstrike"] = { 11, 10, 17, 212 },
			["Darkmid|spineshatter"] = { 7, 8, -65, 224 },
			["Lôlgroundit|spineshatter"] = { 8, 7, -13, 347 },
			["Palabola|spineshatter"] = { 8, 7, 8, 285 },
			["Orcabrina|spineshatter"] = { 3, 9, -22, 139 },
			["Sustanøn|spineshatter"] = { 3, 9, -22, 142 },
			["Aespo|spineshatter"] = { 9, 2, -22, 359 },
			["Sunodaix|spineshatter"] = { 9, 2, 43, 359 },
			["Iggysmalls|spineshatter"] = { 8, 2, 12, 79 },
			["Névermore|spineshatter"] = { 6, 4, -21, 465 },
			["Riotx|spineshatter"] = { 8, 2, 6, 90 },
			["Crazymonkeyx|spineshatter"] = { 6, 3, -19, 182 },
			["Hanmeimei|spineshatter"] = { 5, 2, 6, 514 },
			["Itsrng|spineshatter"] = { 6, 1, 58, 286 },
			["Qusy|spineshatter"] = { 3, 4, -49, 149 },
			["Trongodx|spineshatter"] = { 5, 2, 8, 514 },
			["Shadowteenx|spineshatter"] = { 5, 1, 19, 105 },
			["Dapqueue|spineshatter"] = { 0, 5, -38, 610 },
			["Dominus|spineshatter"] = { 0, 5, -41, 608 },
			["Ilovejade|spineshatter"] = { 2, 1, -15, 266 },
			["Invinciblexx|spineshatter"] = { 2, 1, -15, 255 },
			["Izabelyrg|spineshatter"] = { 1, 1, -5, 189 },
			["Warbunnyx|spineshatter"] = { 0, 2, -35, 532 },
			["Grimroll|thunderstrike"] = { 0, 1, -8, 227 },
			["Krombopulos|spineshatter"] = { 0, 1, -13, 150 },
			["Proxvostix|spineshatter"] = { 0, 1, -17, 105 },
			["Tenacîty|spineshatter"] = { 0, 1, -18, 105 },
		},
	},
}

