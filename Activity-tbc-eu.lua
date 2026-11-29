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
	built = 1795928358,
	builtText = "2026-11-28 11:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 15, 8, 12, 144 },
			["Sustanøn|spineshatter"] = { 15, 8, 10, 145 },
			["Пиноккио|anniversary"] = { 14, 7, 36, 115 },
			["Сократ|anniversary"] = { 14, 7, 36, 156 },
			["Daisyqt|spineshatter"] = { 9, 7, 32, 165 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 30, 14, 87, 144 },
			["Sustanøn|spineshatter"] = { 30, 14, 83, 145 },
			["Ellilol|thunderstrike"] = { 20, 18, -44, 302 },
			["Shadøwsfall|thunderstrike"] = { 20, 18, -44, 306 },
			["Пиноккио|anniversary"] = { 16, 10, 14, 115 },
			["Сократ|anniversary"] = { 16, 10, 14, 156 },
			["Crymez|thunderstrike"] = { 11, 7, 12, 345 },
			["Darcula|thunderstrike"] = { 11, 7, 12, 345 },
			["Daisyqt|spineshatter"] = { 9, 7, 32, 165 },
			["Bimbolo|spineshatter"] = { 8, 7, 23, 315 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 24, 21, -40, 302 },
			["Shadøwsfall|thunderstrike"] = { 24, 21, -40, 306 },
			["Orcabrina|spineshatter"] = { 30, 14, 87, 144 },
			["Sustanøn|spineshatter"] = { 30, 14, 83, 145 },
			["Пиноккио|anniversary"] = { 16, 10, 14, 115 },
			["Сократ|anniversary"] = { 16, 10, 14, 156 },
			["Crymez|thunderstrike"] = { 11, 7, 12, 345 },
			["Darcula|thunderstrike"] = { 11, 7, 12, 345 },
			["Daisyqt|spineshatter"] = { 9, 7, 32, 165 },
			["Bimbolo|spineshatter"] = { 8, 7, 23, 315 },
			["Davedosx|spineshatter"] = { 7, 3, -5, 408 },
			["Milkywetspot|spineshatter"] = { 7, 3, 10, 419 },
			["Invinciblexx|spineshatter"] = { 5, 2, -21, 386 },
			["Rli|spineshatter"] = { 6, 1, -12, 499 },
			["Summerjam|spineshatter"] = { 6, 1, -12, 497 },
			["Bonzilla|spineshatter"] = { 0, 1, -6, 705 },
			["Desecrætion|spineshatter"] = { 0, 1, -6, 705 },
			["Ilovejade|spineshatter"] = { 1, 0, 2, 435 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 24, 21, -40, 302 },
			["Shadøwsfall|thunderstrike"] = { 24, 21, -40, 306 },
			["Orcabrina|spineshatter"] = { 30, 14, 87, 144 },
			["Sustanøn|spineshatter"] = { 30, 14, 83, 145 },
			["Пиноккио|anniversary"] = { 16, 10, 14, 115 },
			["Сократ|anniversary"] = { 16, 10, 14, 156 },
			["Crymez|thunderstrike"] = { 11, 7, 12, 345 },
			["Darcula|thunderstrike"] = { 11, 7, 12, 345 },
			["Daisyqt|spineshatter"] = { 9, 7, 32, 165 },
			["Bimbolo|spineshatter"] = { 8, 7, 23, 315 },
			["Davedosx|spineshatter"] = { 7, 3, -5, 408 },
			["Milkywetspot|spineshatter"] = { 7, 3, 10, 419 },
			["Ilovejade|spineshatter"] = { 5, 2, -21, 435 },
			["Invinciblexx|spineshatter"] = { 5, 2, -21, 386 },
			["Mblol|spineshatter"] = { 3, 4, 8, 762 },
			["Notagainqt|spineshatter"] = { 3, 4, 8, 732 },
			["Rli|spineshatter"] = { 6, 1, -12, 499 },
			["Summerjam|spineshatter"] = { 6, 1, -12, 497 },
			["Bonzilla|spineshatter"] = { 0, 1, -6, 705 },
			["Desecrætion|spineshatter"] = { 0, 1, -6, 705 },
		},
	},
}

