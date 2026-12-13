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
	built = 1797130763,
	builtText = "2026-12-12 09:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Vemma|spineshatter"] = { 9, 9, 26, 45 },
			["Mblol|spineshatter"] = { 8, 9, -71, 40 },
			["Iggysmalls|spineshatter"] = { 8, 1, 29, 19 },
			["Riotx|spineshatter"] = { 8, 1, 23, 30 },
			["Shadowteenx|spineshatter"] = { 5, 1, 19, 45 },
			["Proxvostix|spineshatter"] = { 0, 1, -17, 45 },
			["Tenacîty|spineshatter"] = { 0, 1, -18, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Vemma|spineshatter"] = { 9, 9, 26, 45 },
			["Mblol|spineshatter"] = { 8, 9, -71, 40 },
			["Orcabrina|spineshatter"] = { 3, 9, -22, 79 },
			["Sustanøn|spineshatter"] = { 3, 9, -22, 82 },
			["Iggysmalls|spineshatter"] = { 8, 1, 29, 19 },
			["Riotx|spineshatter"] = { 8, 1, 23, 30 },
			["Crazymonkeyx|spineshatter"] = { 5, 1, 21, 123 },
			["Shadowteenx|spineshatter"] = { 5, 1, 19, 45 },
			["Crymez|thunderstrike"] = { 3, 2, 34, 155 },
			["Darcula|thunderstrike"] = { 3, 2, 34, 152 },
			["Qusy|spineshatter"] = { 1, 3, -38, 89 },
			["Darkmid|spineshatter"] = { 1, 2, -21, 164 },
			["Izabelyrg|spineshatter"] = { 1, 1, -5, 129 },
			["Grimroll|thunderstrike"] = { 0, 1, -8, 167 },
			["Krombopulos|spineshatter"] = { 0, 1, -13, 90 },
			["Proxvostix|spineshatter"] = { 0, 1, -17, 45 },
			["Tenacîty|spineshatter"] = { 0, 1, -18, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 12, 10, 24, 225 },
			["Crymez|thunderstrike"] = { 11, 10, 17, 155 },
			["Darcula|thunderstrike"] = { 11, 10, 17, 152 },
			["Vemma|spineshatter"] = { 9, 9, 26, 45 },
			["Mblol|spineshatter"] = { 8, 9, -71, 40 },
			["Darkmid|spineshatter"] = { 7, 8, -65, 164 },
			["Lôlgroundit|spineshatter"] = { 8, 7, -13, 287 },
			["Palabola|spineshatter"] = { 8, 7, 8, 225 },
			["Orcabrina|spineshatter"] = { 3, 9, -22, 79 },
			["Skullords|spineshatter"] = { 3, 9, -54, 225 },
			["Sustanøn|spineshatter"] = { 3, 9, -22, 82 },
			["Aespo|spineshatter"] = { 9, 2, -22, 299 },
			["Sunodaix|spineshatter"] = { 9, 2, 43, 299 },
			["Iggysmalls|spineshatter"] = { 8, 2, 12, 19 },
			["Riotx|spineshatter"] = { 8, 2, 6, 30 },
			["Crazymonkeyx|spineshatter"] = { 6, 3, -19, 123 },
			["Itsrng|spineshatter"] = { 6, 1, 58, 226 },
			["Qusy|spineshatter"] = { 3, 4, -49, 89 },
			["Shadowteenx|spineshatter"] = { 5, 1, 19, 45 },
			["Ilovejade|spineshatter"] = { 2, 1, -15, 206 },
			["Invinciblexx|spineshatter"] = { 2, 1, -15, 195 },
			["Izabelyrg|spineshatter"] = { 1, 1, -5, 129 },
			["Grimroll|thunderstrike"] = { 0, 1, -8, 167 },
			["Krombopulos|spineshatter"] = { 0, 1, -13, 90 },
			["Proxvostix|spineshatter"] = { 0, 1, -17, 45 },
			["Tenacîty|spineshatter"] = { 0, 1, -18, 45 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Vemma|spineshatter"] = { 17, 9, 106, 45 },
			["Mblol|spineshatter"] = { 16, 9, -39, 40 },
			["Skullords|spineshatter"] = { 13, 12, -42, 225 },
			["Carrÿ|spineshatter"] = { 12, 10, 24, 225 },
			["Crymez|thunderstrike"] = { 11, 10, 17, 155 },
			["Darcula|thunderstrike"] = { 11, 10, 17, 152 },
			["Darkmid|spineshatter"] = { 7, 8, -65, 164 },
			["Lôlgroundit|spineshatter"] = { 8, 7, -13, 287 },
			["Palabola|spineshatter"] = { 8, 7, 8, 225 },
			["Orcabrina|spineshatter"] = { 3, 9, -22, 79 },
			["Sustanøn|spineshatter"] = { 3, 9, -22, 82 },
			["Aespo|spineshatter"] = { 9, 2, -22, 299 },
			["Sunodaix|spineshatter"] = { 9, 2, 43, 299 },
			["Iggysmalls|spineshatter"] = { 8, 2, 12, 19 },
			["Névermore|spineshatter"] = { 6, 4, -21, 405 },
			["Riotx|spineshatter"] = { 8, 2, 6, 30 },
			["Crazymonkeyx|spineshatter"] = { 6, 3, -19, 123 },
			["Hanmeimei|spineshatter"] = { 5, 2, 6, 454 },
			["Itsrng|spineshatter"] = { 6, 1, 58, 226 },
			["Qusy|spineshatter"] = { 3, 4, -49, 89 },
			["Trongodx|spineshatter"] = { 5, 2, 8, 454 },
			["Shadowteenx|spineshatter"] = { 5, 1, 19, 45 },
			["Dapqueue|spineshatter"] = { 0, 5, -38, 550 },
			["Dominus|spineshatter"] = { 0, 5, -41, 548 },
			["Ilovejade|spineshatter"] = { 2, 1, -15, 206 },
			["Invinciblexx|spineshatter"] = { 2, 1, -15, 195 },
			["Izabelyrg|spineshatter"] = { 1, 1, -5, 129 },
			["Warbunnyx|spineshatter"] = { 0, 2, -35, 472 },
			["Grimroll|thunderstrike"] = { 0, 1, -8, 167 },
			["Krombopulos|spineshatter"] = { 0, 1, -13, 90 },
			["Proxvostix|spineshatter"] = { 0, 1, -17, 45 },
			["Tenacîty|spineshatter"] = { 0, 1, -18, 45 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Vemma|spineshatter"] = { 17, 9, 106, 45 },
			["Mblol|spineshatter"] = { 16, 9, -39, 40 },
			["Skullords|spineshatter"] = { 13, 12, -42, 225 },
			["Carrÿ|spineshatter"] = { 12, 10, 24, 225 },
			["Crymez|thunderstrike"] = { 11, 10, 17, 155 },
			["Darcula|thunderstrike"] = { 11, 10, 17, 152 },
			["Darkmid|spineshatter"] = { 7, 8, -65, 164 },
			["Lôlgroundit|spineshatter"] = { 8, 7, -13, 287 },
			["Palabola|spineshatter"] = { 8, 7, 8, 225 },
			["Orcabrina|spineshatter"] = { 3, 9, -22, 79 },
			["Sustanøn|spineshatter"] = { 3, 9, -22, 82 },
			["Aespo|spineshatter"] = { 9, 2, -22, 299 },
			["Sunodaix|spineshatter"] = { 9, 2, 43, 299 },
			["Iggysmalls|spineshatter"] = { 8, 2, 12, 19 },
			["Névermore|spineshatter"] = { 6, 4, -21, 405 },
			["Riotx|spineshatter"] = { 8, 2, 6, 30 },
			["Crazymonkeyx|spineshatter"] = { 6, 3, -19, 123 },
			["Hanmeimei|spineshatter"] = { 5, 2, 6, 454 },
			["Itsrng|spineshatter"] = { 6, 1, 58, 226 },
			["Qusy|spineshatter"] = { 3, 4, -49, 89 },
			["Trongodx|spineshatter"] = { 5, 2, 8, 454 },
			["Shadowteenx|spineshatter"] = { 5, 1, 19, 45 },
			["Dapqueue|spineshatter"] = { 0, 5, -38, 550 },
			["Dominus|spineshatter"] = { 0, 5, -41, 548 },
			["Ilovejade|spineshatter"] = { 2, 1, -15, 206 },
			["Invinciblexx|spineshatter"] = { 2, 1, -15, 195 },
			["Izabelyrg|spineshatter"] = { 1, 1, -5, 129 },
			["Warbunnyx|spineshatter"] = { 0, 2, -35, 472 },
			["Grimroll|thunderstrike"] = { 0, 1, -8, 167 },
			["Krombopulos|spineshatter"] = { 0, 1, -13, 90 },
			["Proxvostix|spineshatter"] = { 0, 1, -17, 45 },
			["Tenacîty|spineshatter"] = { 0, 1, -18, 45 },
		},
	},
}

