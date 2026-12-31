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
	built = 1798693111,
	builtText = "2026-12-30 11:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Hillarybankz|nightslayer"] = { 5, 6, 25, 41 },
			["Woodbugz|nightslayer"] = { 5, 6, 22, 43 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 14, 6, 39, 100 },
			["Xpectdeath|nightslayer"] = { 13, 6, 48, 100 },
			["Hillarybankz|nightslayer"] = { 6, 12, -27, 41 },
			["Shigekazu|nightslayer"] = { 5, 8, -48, 76 },
			["Wílleh|nightslayer"] = { 5, 8, -48, 77 },
			["Woodbugz|nightslayer"] = { 5, 7, 15, 43 },
			["Couchman|dreamscythe"] = { 8, 3, 53, 100 },
			["Gzlol|dreamscythe"] = { 8, 3, 87, 100 },
			["Fáylaxp|nightslayer"] = { 6, 4, -19, 100 },
			["Lunyxd|nightslayer"] = { 5, 3, 19, 100 },
			["Psilocybé|nightslayer"] = { 5, 3, 1, 100 },
			["Peacemanx|nightslayer"] = { 4, 3, -7, 100 },
			["Rmbrain|nightslayer"] = { 4, 3, -1, 100 },
			["Woodbugs|nightslayer"] = { 1, 5, -58, 100 },
			["Doobmaxtwo|nightslayer"] = { 5, 0, 28, 100 },
			["Slimefeldx|nightslayer"] = { 1, 3, -19, 100 },
			["Zonixx|nightslayer"] = { 1, 3, -43, 100 },
			["Triylz|nightslayer"] = { 3, 0, 22, 115 },
			["Jackodawackö|nightslayer"] = { 2, 0, 22, 100 },
			["Onfarm|nightslayer"] = { 0, 2, -19, 100 },
			["Willinek|nightslayer"] = { 0, 2, -2, 169 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 21, 6, 80, 100 },
			["Xpectdeath|nightslayer"] = { 19, 6, 91, 100 },
			["Hillarybankz|nightslayer"] = { 6, 12, -27, 41 },
			["Shigekazu|nightslayer"] = { 5, 8, -48, 76 },
			["Wílleh|nightslayer"] = { 5, 8, -48, 77 },
			["Woodbugz|nightslayer"] = { 5, 7, 15, 43 },
			["Couchman|dreamscythe"] = { 8, 3, 53, 100 },
			["Gzlol|dreamscythe"] = { 8, 3, 87, 100 },
			["Fáylaxp|nightslayer"] = { 6, 4, -19, 100 },
			["Lunyxd|nightslayer"] = { 5, 3, 19, 100 },
			["Psilocybé|nightslayer"] = { 5, 3, 1, 100 },
			["Albophd|nightslayer"] = { 1, 6, -60, 280 },
			["Peacemanx|nightslayer"] = { 4, 3, -7, 100 },
			["Rmbrain|nightslayer"] = { 4, 3, -1, 100 },
			["Tehexd|nightslayer"] = { 1, 6, -39, 280 },
			["Woodbugs|nightslayer"] = { 1, 5, -58, 100 },
			["Doobmaxtwo|nightslayer"] = { 5, 0, 28, 100 },
			["Triylz|nightslayer"] = { 5, 0, 28, 115 },
			["Slimefeldx|nightslayer"] = { 1, 3, -19, 100 },
			["Zonixx|nightslayer"] = { 1, 3, -43, 100 },
			["Chancesxd|nightslayer"] = { 2, 0, 15, 198 },
			["Jackodawackö|nightslayer"] = { 2, 0, 22, 100 },
			["Kamí|nightslayer"] = { 2, 0, 2, 275 },
			["Onfarm|nightslayer"] = { 0, 2, -19, 100 },
			["Willinek|nightslayer"] = { 0, 2, -2, 169 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 21, 6, 80, 100 },
			["Xpectdeath|nightslayer"] = { 19, 6, 91, 100 },
			["Hillarybankz|nightslayer"] = { 6, 12, -27, 41 },
			["Shigekazu|nightslayer"] = { 5, 8, -48, 76 },
			["Wílleh|nightslayer"] = { 5, 8, -48, 77 },
			["Woodbugz|nightslayer"] = { 5, 7, 15, 43 },
			["Couchman|dreamscythe"] = { 8, 3, 53, 100 },
			["Gzlol|dreamscythe"] = { 8, 3, 87, 100 },
			["Fáylaxp|nightslayer"] = { 6, 4, -19, 100 },
			["Lunyxd|nightslayer"] = { 5, 3, 19, 100 },
			["Psilocybé|nightslayer"] = { 5, 3, 1, 100 },
			["Albophd|nightslayer"] = { 1, 6, -60, 280 },
			["Peacemanx|nightslayer"] = { 4, 3, -7, 100 },
			["Rmbrain|nightslayer"] = { 4, 3, -1, 100 },
			["Tehexd|nightslayer"] = { 1, 6, -39, 280 },
			["Woodbugs|nightslayer"] = { 1, 5, -58, 100 },
			["Doobmaxtwo|nightslayer"] = { 5, 0, 28, 100 },
			["Triylz|nightslayer"] = { 5, 0, 28, 115 },
			["Slimefeldx|nightslayer"] = { 1, 3, -19, 100 },
			["Zonixx|nightslayer"] = { 1, 3, -43, 100 },
			["Chancesxd|nightslayer"] = { 2, 0, 15, 198 },
			["Jackodawackö|nightslayer"] = { 2, 0, 22, 100 },
			["Kamí|nightslayer"] = { 2, 0, 2, 275 },
			["Onfarm|nightslayer"] = { 0, 2, -19, 100 },
			["Willinek|nightslayer"] = { 0, 2, -2, 169 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 21, 25, 98, 100 },
			["Morepower|nightslayer"] = { 21, 6, 80, 100 },
			["Xpectdeath|nightslayer"] = { 19, 6, 91, 100 },
			["Möxie|dreamscythe"] = { 13, 8, 18, 1341 },
			["Hillarybankz|nightslayer"] = { 6, 12, -27, 41 },
			["Shigekazu|nightslayer"] = { 8, 8, -36, 76 },
			["Wílleh|nightslayer"] = { 8, 8, -36, 77 },
			["Kipesh|nightslayer"] = { 5, 7, -30, 1195 },
			["Peachnut|nightslayer"] = { 5, 7, -30, 1180 },
			["Tortapwndr|nightslayer"] = { 5, 7, -1, 1360 },
			["Woodbugz|nightslayer"] = { 5, 7, 15, 43 },
			["Zofì|nightslayer"] = { 5, 7, 1, 1360 },
			["Couchman|dreamscythe"] = { 8, 3, 53, 100 },
			["Fáylaxp|nightslayer"] = { 6, 4, -19, 100 },
			["Quirkymoans|dreamscythe"] = { 8, 2, 57, 1310 },
			["Wzbx|dreamscythe"] = { 8, 2, 45, 1180 },
			["Lunyxd|nightslayer"] = { 5, 3, 19, 100 },
			["Psilocybé|nightslayer"] = { 5, 3, 1, 100 },
			["Smeld|dreamscythe"] = { 6, 2, 29, 1360 },
			["Zvn|dreamscythe"] = { 6, 2, 35, 1360 },
			["Albophd|nightslayer"] = { 1, 6, -60, 280 },
			["Peacemanx|nightslayer"] = { 4, 3, -7, 100 },
			["Rmbrain|nightslayer"] = { 4, 3, -1, 100 },
			["Tehexd|nightslayer"] = { 1, 6, -39, 280 },
			["Woodbugs|nightslayer"] = { 1, 5, -58, 100 },
			["Doobmaxtwo|nightslayer"] = { 5, 0, 28, 100 },
			["Triylz|nightslayer"] = { 5, 0, 28, 115 },
			["Slimefeldx|nightslayer"] = { 1, 3, -19, 100 },
			["Zonixx|nightslayer"] = { 1, 3, -43, 100 },
			["Chancesxd|nightslayer"] = { 2, 0, 15, 198 },
			["Jackodawackö|nightslayer"] = { 2, 0, 22, 100 },
			["Kamí|nightslayer"] = { 2, 0, 2, 275 },
			["Onfarm|nightslayer"] = { 0, 2, -19, 100 },
			["Willinek|nightslayer"] = { 0, 2, -2, 169 },
		},
	},
}

