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
	built = 1797137965,
	builtText = "2026-12-12 11:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Vemma|spineshatter"] = { 0, 1, -7, 55 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Vemma|spineshatter"] = { 9, 10, 19, 55 },
			["Mblol|spineshatter"] = { 8, 9, -71, 160 },
			["Iggysmalls|spineshatter"] = { 8, 1, 29, 139 },
			["Riotx|spineshatter"] = { 8, 1, 23, 150 },
			["Shadowteenx|spineshatter"] = { 5, 1, 19, 165 },
			["Proxvostix|spineshatter"] = { 0, 1, -17, 165 },
			["Tenacîty|spineshatter"] = { 0, 1, -18, 165 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 12, 10, 24, 345 },
			["Crymez|thunderstrike"] = { 11, 10, 17, 275 },
			["Darcula|thunderstrike"] = { 11, 10, 17, 272 },
			["Vemma|spineshatter"] = { 9, 10, 19, 55 },
			["Mblol|spineshatter"] = { 8, 9, -71, 160 },
			["Palabola|spineshatter"] = { 8, 7, 8, 345 },
			["Orcabrina|spineshatter"] = { 3, 9, -22, 199 },
			["Sustanøn|spineshatter"] = { 3, 9, -22, 202 },
			["Iggysmalls|spineshatter"] = { 8, 2, 12, 139 },
			["Riotx|spineshatter"] = { 8, 2, 6, 150 },
			["Crazymonkeyx|spineshatter"] = { 6, 3, -19, 243 },
			["Itsrng|spineshatter"] = { 6, 1, 58, 346 },
			["Qusy|spineshatter"] = { 3, 4, -49, 209 },
			["Shadowteenx|spineshatter"] = { 5, 1, 19, 165 },
			["Skullords|spineshatter"] = { 2, 3, -13, 345 },
			["Darkmid|spineshatter"] = { 1, 2, -21, 284 },
			["Ilovejade|spineshatter"] = { 2, 1, -15, 326 },
			["Invinciblexx|spineshatter"] = { 2, 1, -15, 315 },
			["Izabelyrg|spineshatter"] = { 1, 1, -5, 249 },
			["Grimroll|thunderstrike"] = { 0, 1, -8, 287 },
			["Krombopulos|spineshatter"] = { 0, 1, -13, 210 },
			["Proxvostix|spineshatter"] = { 0, 1, -17, 165 },
			["Tenacîty|spineshatter"] = { 0, 1, -18, 165 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Vemma|spineshatter"] = { 17, 10, 99, 55 },
			["Mblol|spineshatter"] = { 16, 9, -39, 160 },
			["Skullords|spineshatter"] = { 13, 12, -42, 345 },
			["Carrÿ|spineshatter"] = { 12, 10, 24, 345 },
			["Crymez|thunderstrike"] = { 11, 10, 17, 275 },
			["Darcula|thunderstrike"] = { 11, 10, 17, 272 },
			["Darkmid|spineshatter"] = { 7, 8, -65, 284 },
			["Lôlgroundit|spineshatter"] = { 8, 7, -13, 407 },
			["Palabola|spineshatter"] = { 8, 7, 8, 345 },
			["Orcabrina|spineshatter"] = { 3, 9, -22, 199 },
			["Sustanøn|spineshatter"] = { 3, 9, -22, 202 },
			["Aespo|spineshatter"] = { 9, 2, -22, 419 },
			["Sunodaix|spineshatter"] = { 9, 2, 43, 419 },
			["Iggysmalls|spineshatter"] = { 8, 2, 12, 139 },
			["Névermore|spineshatter"] = { 6, 4, -21, 525 },
			["Riotx|spineshatter"] = { 8, 2, 6, 150 },
			["Crazymonkeyx|spineshatter"] = { 6, 3, -19, 243 },
			["Hanmeimei|spineshatter"] = { 5, 2, 6, 575 },
			["Itsrng|spineshatter"] = { 6, 1, 58, 346 },
			["Qusy|spineshatter"] = { 3, 4, -49, 209 },
			["Trongodx|spineshatter"] = { 5, 2, 8, 574 },
			["Shadowteenx|spineshatter"] = { 5, 1, 19, 165 },
			["Dapqueue|spineshatter"] = { 0, 5, -38, 671 },
			["Dominus|spineshatter"] = { 0, 5, -41, 668 },
			["Ilovejade|spineshatter"] = { 2, 1, -15, 326 },
			["Invinciblexx|spineshatter"] = { 2, 1, -15, 315 },
			["Izabelyrg|spineshatter"] = { 1, 1, -5, 249 },
			["Warbunnyx|spineshatter"] = { 0, 2, -35, 592 },
			["Grimroll|thunderstrike"] = { 0, 1, -8, 287 },
			["Krombopulos|spineshatter"] = { 0, 1, -13, 210 },
			["Proxvostix|spineshatter"] = { 0, 1, -17, 165 },
			["Tenacîty|spineshatter"] = { 0, 1, -18, 165 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Vemma|spineshatter"] = { 17, 10, 99, 55 },
			["Mblol|spineshatter"] = { 16, 9, -39, 160 },
			["Skullords|spineshatter"] = { 13, 12, -42, 345 },
			["Carrÿ|spineshatter"] = { 12, 10, 24, 345 },
			["Crymez|thunderstrike"] = { 11, 10, 17, 275 },
			["Darcula|thunderstrike"] = { 11, 10, 17, 272 },
			["Darkmid|spineshatter"] = { 7, 8, -65, 284 },
			["Lôlgroundit|spineshatter"] = { 8, 7, -13, 407 },
			["Palabola|spineshatter"] = { 8, 7, 8, 345 },
			["Orcabrina|spineshatter"] = { 3, 9, -22, 199 },
			["Sustanøn|spineshatter"] = { 3, 9, -22, 202 },
			["Aespo|spineshatter"] = { 9, 2, -22, 419 },
			["Sunodaix|spineshatter"] = { 9, 2, 43, 419 },
			["Iggysmalls|spineshatter"] = { 8, 2, 12, 139 },
			["Névermore|spineshatter"] = { 6, 4, -21, 525 },
			["Riotx|spineshatter"] = { 8, 2, 6, 150 },
			["Crazymonkeyx|spineshatter"] = { 6, 3, -19, 243 },
			["Hanmeimei|spineshatter"] = { 5, 2, 6, 575 },
			["Itsrng|spineshatter"] = { 6, 1, 58, 346 },
			["Qusy|spineshatter"] = { 3, 4, -49, 209 },
			["Trongodx|spineshatter"] = { 5, 2, 8, 574 },
			["Shadowteenx|spineshatter"] = { 5, 1, 19, 165 },
			["Dapqueue|spineshatter"] = { 0, 5, -38, 671 },
			["Dominus|spineshatter"] = { 0, 5, -41, 668 },
			["Ilovejade|spineshatter"] = { 2, 1, -15, 326 },
			["Invinciblexx|spineshatter"] = { 2, 1, -15, 315 },
			["Izabelyrg|spineshatter"] = { 1, 1, -5, 249 },
			["Warbunnyx|spineshatter"] = { 0, 2, -35, 592 },
			["Grimroll|thunderstrike"] = { 0, 1, -8, 287 },
			["Krombopulos|spineshatter"] = { 0, 1, -13, 210 },
			["Proxvostix|spineshatter"] = { 0, 1, -17, 165 },
			["Tenacîty|spineshatter"] = { 0, 1, -18, 165 },
		},
	},
}

