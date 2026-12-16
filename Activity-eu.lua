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

ns.ACTIVITY_BY_REGION["eu"] = {
	built = 1797390026,
	builtText = "2026-12-15 10:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 5, 1, -1, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Talbyfirst|shekzeer"] = { 3, 7, -6, 99 },
			["Twarlx|shekzeer"] = { 3, 7, -11, 100 },
			["Jakamaestro|shekzeer"] = { 5, 1, 1, 125 },
			["Madaurmada|shekzeer"] = { 5, 1, -1, 46 },
			["Nattywarrior|shekzeer"] = { 1, 3, 15, 166 },
			["Nollij|shekzeer"] = { 1, 2, -9, 166 },
			["Angrycubanx|shekzeer"] = { 2, 0, 13, 100 },
			["Noneedrof|shekzeer"] = { 2, 0, 46, 100 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Jakamaestro|shekzeer"] = { 13, 6, 9, 125 },
			["Madaurmada|shekzeer"] = { 13, 6, 3, 46 },
			["Savexx|shekzeer"] = { 5, 8, -21, 236 },
			["Sofear|everlook"] = { 5, 8, -20, 279 },
			["Brazqrx|shekzeer"] = { 6, 5, -8, 308 },
			["Enjoybro|shekzeer"] = { 6, 5, -8, 305 },
			["Talbyfirst|shekzeer"] = { 3, 7, -6, 99 },
			["Twarlx|shekzeer"] = { 3, 7, -11, 100 },
			["Huanita|shekzeer"] = { 0, 9, -51, 204 },
			["Tackiella|shekzeer"] = { 0, 9, -49, 204 },
			["Angrycubanx|shekzeer"] = { 6, 1, 32, 100 },
			["Rainbôwrider|shekzeer"] = { 2, 5, -12, 337 },
			["Sumtinrother|shekzeer"] = { 2, 5, -12, 336 },
			["Cavitaas|ook-ook"] = { 6, 0, 38, 227 },
			["Nattywarrior|shekzeer"] = { 2, 4, 29, 166 },
			["Nollij|shekzeer"] = { 2, 4, -14, 166 },
			["Sixtyzen|everlook"] = { 6, 0, 38, 227 },
			["Sugarbear|shekzeer"] = { 4, 1, 49, 212 },
			["Santanå|shekzeer"] = { 0, 3, 0, 260 },
			["Commitment|shekzeer"] = { 0, 2, -36, 342 },
			["Noneedrof|shekzeer"] = { 2, 0, 46, 100 },
			["Tilirao|mirage-raceway"] = { 0, 2, 0, 227 },
			["Srtwhippa|everlook"] = { 1, 0, 10, 296 },
			["Zok|shekzeer"] = { 1, 0, 8, 298 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 18, 7, 12, 46 },
			["Brazqrx|shekzeer"] = { 8, 13, -86, 308 },
			["Jakamaestro|shekzeer"] = { 13, 7, 4, 125 },
			["Enjoybro|shekzeer"] = { 9, 10, -36, 305 },
			["Seaudpurin|shekzeer"] = { 5, 10, 26, 411 },
			["Savexx|shekzeer"] = { 5, 8, -21, 236 },
			["Sofear|everlook"] = { 5, 8, -20, 279 },
			["Rainbôwrider|shekzeer"] = { 4, 6, 13, 337 },
			["Sumtinrother|shekzeer"] = { 4, 6, 13, 336 },
			["Talbyfirst|shekzeer"] = { 3, 7, -6, 99 },
			["Twarlx|shekzeer"] = { 3, 7, -11, 100 },
			["Huanita|shekzeer"] = { 0, 9, -51, 204 },
			["Tackiella|shekzeer"] = { 0, 9, -49, 204 },
			["Abdiwallahi|shekzeer"] = { 1, 7, -71, 407 },
			["Seera|shekzeer"] = { 3, 5, 26, 407 },
			["Angrycubanx|shekzeer"] = { 6, 1, 32, 100 },
			["Ivonsa|garalon"] = { 2, 5, -12, 522 },
			["Cavitaas|ook-ook"] = { 6, 0, 38, 227 },
			["Nattywarrior|shekzeer"] = { 2, 4, 29, 166 },
			["Nollij|shekzeer"] = { 2, 4, -14, 166 },
			["Sixtyzen|everlook"] = { 6, 0, 38, 227 },
			["Sugarbear|shekzeer"] = { 4, 1, 49, 212 },
			["Madapasaax|shekzeer"] = { 3, 1, 4, 407 },
			["Taillung|shekzeer"] = { 3, 1, 0, 466 },
			["Crazyskill|shekzeer"] = { 3, 0, 51, 597 },
			["Santanå|shekzeer"] = { 0, 3, 0, 260 },
			["Vercettixx|shekzeer"] = { 3, 0, 9, 407 },
			["Цианидвектор|flamegor"] = { 3, 0, 54, 598 },
			["Commitment|shekzeer"] = { 0, 2, -36, 342 },
			["Noneedrof|shekzeer"] = { 2, 0, 46, 100 },
			["Satåna|shekzeer"] = { 2, 0, 6, 462 },
			["Tilirao|mirage-raceway"] = { 0, 2, 0, 227 },
			["Vêrcêttîx|shekzeer"] = { 2, 0, 6, 462 },
			["Srtwhippa|everlook"] = { 1, 0, 10, 296 },
			["Zok|shekzeer"] = { 1, 0, 8, 298 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 19, 7, 19, 46 },
			["Brazqrx|shekzeer"] = { 9, 15, -80, 308 },
			["Jakamaestro|shekzeer"] = { 13, 7, 4, 125 },
			["Enjoybro|shekzeer"] = { 9, 10, -36, 305 },
			["Savexx|shekzeer"] = { 6, 13, -39, 236 },
			["Sofear|everlook"] = { 5, 11, -42, 279 },
			["Seaudpurin|shekzeer"] = { 5, 10, 26, 411 },
			["Rainbôwrider|shekzeer"] = { 4, 6, 13, 337 },
			["Sumtinrother|shekzeer"] = { 4, 6, 13, 336 },
			["Talbyfirst|shekzeer"] = { 3, 7, -6, 99 },
			["Twarlx|shekzeer"] = { 3, 7, -11, 100 },
			["Huanita|shekzeer"] = { 0, 9, -51, 204 },
			["Madapasaax|shekzeer"] = { 7, 2, 9, 407 },
			["Tackiella|shekzeer"] = { 0, 9, -49, 204 },
			["Abdiwallahi|shekzeer"] = { 1, 7, -71, 407 },
			["Seera|shekzeer"] = { 3, 5, 26, 407 },
			["Angrycubanx|shekzeer"] = { 6, 1, 32, 100 },
			["Ivonsa|garalon"] = { 2, 5, -12, 522 },
			["Cavitaas|ook-ook"] = { 6, 0, 38, 227 },
			["Nattywarrior|shekzeer"] = { 2, 4, 29, 166 },
			["Nollij|shekzeer"] = { 2, 4, -14, 166 },
			["Sixtyzen|everlook"] = { 6, 0, 38, 227 },
			["Sugarbear|shekzeer"] = { 4, 1, 49, 212 },
			["Taillung|shekzeer"] = { 3, 1, 0, 466 },
			["Crazyskill|shekzeer"] = { 3, 0, 51, 597 },
			["Santanå|shekzeer"] = { 0, 3, 0, 260 },
			["Vercettixx|shekzeer"] = { 3, 0, 9, 407 },
			["Цианидвектор|flamegor"] = { 3, 0, 54, 598 },
			["Commitment|shekzeer"] = { 0, 2, -36, 342 },
			["Noneedrof|shekzeer"] = { 2, 0, 46, 100 },
			["Satåna|shekzeer"] = { 2, 0, 6, 462 },
			["Tilirao|mirage-raceway"] = { 0, 2, 0, 227 },
			["Vêrcêttîx|shekzeer"] = { 2, 0, 6, 462 },
			["Srtwhippa|everlook"] = { 1, 0, 10, 296 },
			["Zok|shekzeer"] = { 1, 0, 8, 298 },
		},
	},
}

