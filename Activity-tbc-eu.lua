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
	built = 1798901958,
	builtText = "2027-01-02 09:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Gougerx|spineshatter"] = { 0, 1, -10, 50 },
			["Nimmsi|thunderstrike"] = { 1, 0, 2, 45 },
			["Phukkhislife|thunderstrike"] = { 1, 0, 2, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Gougerx|spineshatter"] = { 0, 1, -10, 50 },
			["Nimmsi|thunderstrike"] = { 1, 0, 2, 45 },
			["Phukkhislife|thunderstrike"] = { 1, 0, 2, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gougerx|spineshatter"] = { 0, 1, -10, 50 },
			["Nimmsi|thunderstrike"] = { 1, 0, 2, 45 },
			["Phukkhislife|thunderstrike"] = { 1, 0, 2, 45 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gougerx|spineshatter"] = { 0, 1, -10, 50 },
			["Nimmsi|thunderstrike"] = { 1, 0, 2, 45 },
			["Phukkhislife|thunderstrike"] = { 1, 0, 2, 45 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 26, 32, 36, 856 },
			["Daisyqt|spineshatter"] = { 26, 32, 36, 856 },
			["Mblol|spineshatter"] = { 19, 18, 36, 880 },
			["Nimmsi|thunderstrike"] = { 23, 13, 46, 45 },
			["Phukkhislife|thunderstrike"] = { 23, 13, 46, 45 },
			["Guzimir|spineshatter"] = { 16, 13, 39, 879 },
			["Íspøvéð|spineshatter"] = { 13, 15, -14, 929 },
			["Zeby|spineshatter"] = { 13, 15, -35, 929 },
			["Rahelxøxø|spineshatter"] = { 18, 7, -66, 824 },
			["Mykaratist|spineshatter"] = { 16, 7, 237, 815 },
			["Rickypeepee|spineshatter"] = { 16, 7, 110, 826 },
			["Drainèr|spineshatter"] = { 10, 12, -49, 823 },
			["Schurkelade|spineshatter"] = { 12, 9, -36, 810 },
			["Xnatry|spineshatter"] = { 9, 11, -53, 825 },
			["Fbiopenop|spineshatter"] = { 9, 9, 5, 902 },
			["Taurenglory|spineshatter"] = { 9, 6, 110, 916 },
			["Meramoon|spineshatter"] = { 6, 7, -49, 921 },
			["Quernx|spineshatter"] = { 9, 4, 34, 1339 },
			["Stupidänimal|spineshatter"] = { 9, 4, 34, 1338 },
			["Tomatohead|spineshatter"] = { 6, 7, -49, 920 },
			["Anla|spineshatter"] = { 7, 5, 19, 854 },
			["Praysx|spineshatter"] = { 6, 6, -70, 1200 },
			["Qusy|spineshatter"] = { 7, 5, 78, 999 },
			["Scratm|spineshatter"] = { 6, 6, -35, 1198 },
			["Driljr|spineshatter"] = { 6, 5, -40, 1089 },
			["Lexingtón|spineshatter"] = { 6, 5, 2, 924 },
			["Davedosx|spineshatter"] = { 5, 5, -33, 1047 },
			["Ilovejade|spineshatter"] = { 3, 7, -46, 1092 },
			["Invinciblexx|spineshatter"] = { 3, 7, -46, 1092 },
			["Milkywetspot|spineshatter"] = { 5, 5, -24, 1047 },
			["Nosoxx|thunderstrike"] = { 4, 6, -49, 1176 },
			["Oînk|spineshatter"] = { 6, 4, -44, 920 },
			["Leekar|spineshatter"] = { 6, 3, 51, 1125 },
			["Anlaa|spineshatter"] = { 5, 2, 50, 945 },
			["Crabzxtrapzx|spineshatter"] = { 2, 4, -36, 1015 },
			["Évident|spineshatter"] = { 6, 0, 31, 1057 },
			["Ironrambo|spineshatter"] = { 6, 0, 31, 1050 },
			["Málte|spineshatter"] = { 2, 4, -41, 1016 },
			["Derssia|spineshatter"] = { 2, 3, -36, 1106 },
			["Aziegødx|spineshatter"] = { 3, 1, 18, 850 },
			["Crabzx|spineshatter"] = { 1, 2, -12, 1054 },
			["Màlte|spineshatter"] = { 1, 2, -24, 1054 },
			["Darkmid|spineshatter"] = { 1, 1, 5, 945 },
			["Hangaa|spineshatter"] = { 0, 2, -23, 945 },
			["Obeesi|spineshatter"] = { 1, 1, -6, 945 },
			["Temuworldles|spineshatter"] = { 1, 1, 2, 1026 },
			["Gougerx|spineshatter"] = { 0, 1, -10, 50 },
			["Mâdàrá|spineshatter"] = { 0, 1, -9, 945 },
			["Maviax|spineshatter"] = { 1, 0, 8, 1305 },
			["Monstertilin|thunderstrike"] = { 1, 0, 3, 1426 },
			["Pipøup|spineshatter"] = { 1, 0, 8, 1305 },
			["Syztem|spineshatter"] = { 0, 1, -14, 1418 },
		},
	},
}

