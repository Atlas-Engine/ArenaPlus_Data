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
	built = 1795924759,
	builtText = "2026-11-28 10:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Пиноккио|anniversary"] = { 1, 0, 10, 55 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 15, 8, 12, 85 },
			["Sustanøn|spineshatter"] = { 15, 8, 10, 85 },
			["Пиноккио|anniversary"] = { 14, 7, 36, 55 },
			["Сократ|anniversary"] = { 14, 7, 36, 96 },
			["Daisyqt|spineshatter"] = { 9, 7, 32, 105 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 30, 14, 87, 85 },
			["Sustanøn|spineshatter"] = { 30, 14, 83, 85 },
			["Ellilol|thunderstrike"] = { 20, 18, -44, 242 },
			["Shadøwsfall|thunderstrike"] = { 20, 18, -44, 246 },
			["Пиноккио|anniversary"] = { 16, 10, 14, 55 },
			["Сократ|anniversary"] = { 16, 10, 14, 96 },
			["Crymez|thunderstrike"] = { 11, 7, 12, 285 },
			["Darcula|thunderstrike"] = { 11, 7, 12, 285 },
			["Daisyqt|spineshatter"] = { 9, 7, 32, 105 },
			["Bimbolo|spineshatter"] = { 8, 7, 23, 255 },
			["Davedosx|spineshatter"] = { 7, 3, -5, 348 },
			["Milkywetspot|spineshatter"] = { 7, 3, 10, 359 },
			["Invinciblexx|spineshatter"] = { 1, 0, 2, 326 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 24, 21, -40, 242 },
			["Shadøwsfall|thunderstrike"] = { 24, 21, -40, 246 },
			["Orcabrina|spineshatter"] = { 30, 14, 87, 85 },
			["Sustanøn|spineshatter"] = { 30, 14, 83, 85 },
			["Пиноккио|anniversary"] = { 16, 10, 14, 55 },
			["Сократ|anniversary"] = { 16, 10, 14, 96 },
			["Crymez|thunderstrike"] = { 11, 7, 12, 285 },
			["Darcula|thunderstrike"] = { 11, 7, 12, 285 },
			["Daisyqt|spineshatter"] = { 9, 7, 32, 105 },
			["Bimbolo|spineshatter"] = { 8, 7, 23, 255 },
			["Davedosx|spineshatter"] = { 7, 3, -5, 348 },
			["Milkywetspot|spineshatter"] = { 7, 3, 10, 359 },
			["Ilovejade|spineshatter"] = { 5, 2, -21, 375 },
			["Invinciblexx|spineshatter"] = { 5, 2, -21, 326 },
			["Mblol|spineshatter"] = { 3, 4, 8, 702 },
			["Notagainqt|spineshatter"] = { 3, 4, 8, 672 },
			["Rli|spineshatter"] = { 6, 1, -12, 439 },
			["Summerjam|spineshatter"] = { 6, 1, -12, 437 },
			["Bonzilla|spineshatter"] = { 0, 1, -6, 645 },
			["Desecrætion|spineshatter"] = { 0, 1, -6, 645 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 24, 21, -40, 242 },
			["Shadøwsfall|thunderstrike"] = { 24, 21, -40, 246 },
			["Orcabrina|spineshatter"] = { 30, 14, 87, 85 },
			["Sustanøn|spineshatter"] = { 30, 14, 83, 85 },
			["Пиноккио|anniversary"] = { 16, 10, 14, 55 },
			["Сократ|anniversary"] = { 16, 10, 14, 96 },
			["Crymez|thunderstrike"] = { 11, 7, 12, 285 },
			["Darcula|thunderstrike"] = { 11, 7, 12, 285 },
			["Daisyqt|spineshatter"] = { 9, 7, 32, 105 },
			["Bimbolo|spineshatter"] = { 8, 7, 23, 255 },
			["Davedosx|spineshatter"] = { 7, 3, -5, 348 },
			["Milkywetspot|spineshatter"] = { 7, 3, 10, 359 },
			["Ilovejade|spineshatter"] = { 5, 2, -21, 375 },
			["Invinciblexx|spineshatter"] = { 5, 2, -21, 326 },
			["Mblol|spineshatter"] = { 3, 4, 8, 702 },
			["Notagainqt|spineshatter"] = { 3, 4, 8, 672 },
			["Rli|spineshatter"] = { 6, 1, -12, 439 },
			["Summerjam|spineshatter"] = { 6, 1, -12, 437 },
			["Bonzilla|spineshatter"] = { 0, 1, -6, 645 },
			["Desecrætion|spineshatter"] = { 0, 1, -6, 645 },
		},
	},
}

