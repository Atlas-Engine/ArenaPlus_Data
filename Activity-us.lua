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

ns.ACTIVITY_BY_REGION["us"] = {
	built = 1798138787,
	builtText = "2026-12-24 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Absolutzero|nazgrim"] = { 3, 0, 19, 9 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Absolutzero|nazgrim"] = { 3, 0, 19, 9 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Absolutzero|nazgrim"] = { 3, 0, 19, 9 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 8, 2, 47, 641 },
			["Virtuoso|raden"] = { 8, 2, 47, 642 },
			["Stattic|arugal-au"] = { 1, 7, -81, 609 },
			["Ynweaver|nazgrim"] = { 1, 7, -70, 576 },
			["Piratepete|raden"] = { 5, 1, 95, 576 },
			["Naïlo|galakras"] = { 0, 4, 0, 712 },
			["Nuzzles|raden"] = { 1, 3, -17, 708 },
			["Sadarade|raden"] = { 1, 3, -20, 707 },
			["Absolutzero|nazgrim"] = { 3, 0, 19, 9 },
			["Bouddha|raden"] = { 3, 0, 18, 396 },
			["Brètt|raden"] = { 1, 1, 23, 576 },
			["Gooseus|pagle"] = { 2, 0, 25, 469 },
			["Hustlehard|pagle"] = { 0, 2, 0, 695 },
			["Juliuscaesar|pagle"] = { 2, 0, 31, 576 },
			["Poizøønzx|galakras"] = { 1, 1, 7, 576 },
			["Skeletonzx|galakras"] = { 0, 2, -25, 396 },
			["Hewters|lei-shen"] = { 0, 1, -6, 396 },
			["Pzychoze|lei-shen"] = { 0, 1, -11, 576 },
			["Statticw|arugal-au"] = { 1, 0, 15, 711 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 37, 10, 104, 641 },
			["Virtuoso|raden"] = { 37, 10, 104, 642 },
			["Atreyuz|galakras"] = { 12, 9, 14, 756 },
			["Dankenbrew|lei-shen"] = { 12, 9, -1, 756 },
			["Miposhká|lei-shen"] = { 7, 8, 102, 839 },
			["Naïlo|galakras"] = { 7, 7, 154, 712 },
			["Drewwd|nazgrim"] = { 7, 6, 13, 848 },
			["Lukehunts|nazgrim"] = { 7, 6, -9, 847 },
			["Dásh|nazgrim"] = { 3, 7, -23, 756 },
			["Lukexl|nazgrim"] = { 3, 7, -28, 756 },
			["Bichsluvsosa|pagle"] = { 4, 5, 6, 725 },
			["Dankorbs|pagle"] = { 4, 5, 12, 909 },
			["Fingerplay|galakras"] = { 5, 4, 31, 936 },
			["Gigawimpx|raden"] = { 4, 5, 32, 897 },
			["Lukangaruko|pagle"] = { 1, 8, -16, 756 },
			["Nuzzles|raden"] = { 2, 7, -54, 708 },
			["Sadarade|raden"] = { 2, 7, -60, 707 },
			["Sponsorx|pagle"] = { 5, 4, -31, 918 },
			["Stattic|arugal-au"] = { 1, 7, -81, 609 },
			["Twangly|pagle"] = { 3, 5, -27, 839 },
			["Ynweaver|nazgrim"] = { 1, 7, -70, 576 },
			["Butthuff|pagle"] = { 1, 6, -27, 799 },
			["Totemzz|immerseus"] = { 4, 3, 61, 1019 },
			["Nurfthemonk|raden"] = { 4, 2, 20, 756 },
			["Piratepete|raden"] = { 5, 1, 95, 576 },
			["Bagelcave|nazgrim"] = { 1, 4, -24, 784 },
			["Forbes|pagle"] = { 1, 4, -39, 781 },
			["Nøved|pagle"] = { 3, 2, 37, 936 },
			["Theweave|raden"] = { 4, 1, 12, 844 },
			["Xander|raden"] = { 4, 1, 15, 842 },
			["Moneymay|pagle"] = { 2, 2, -6, 967 },
			["Xcen|raden"] = { 1, 3, 22, 963 },
			["Absolutzero|nazgrim"] = { 3, 0, 19, 9 },
			["Bbatta|pagle"] = { 0, 3, 0, 1016 },
			["Bouddha|raden"] = { 3, 0, 18, 396 },
			["Daburghcuz|pagle"] = { 0, 3, -22, 1082 },
			["Killstrike|immerseus"] = { 0, 3, -15, 1082 },
			["Brètt|raden"] = { 1, 1, 23, 576 },
			["Creamytotem|galakras"] = { 0, 2, 0, 854 },
			["Gooseus|pagle"] = { 2, 0, 25, 469 },
			["Hustlehard|pagle"] = { 0, 2, 0, 695 },
			["Juliuscaesar|pagle"] = { 2, 0, 31, 576 },
			["Lokopoko|pagle"] = { 0, 2, 0, 765 },
			["Poizøønzx|galakras"] = { 1, 1, 7, 576 },
			["Reflex|raden"] = { 1, 1, 5, 922 },
			["Skeletonzx|galakras"] = { 0, 2, -25, 396 },
			["Statticw|arugal-au"] = { 2, 0, 28, 711 },
			["Champmage|raden"] = { 1, 0, 10, 770 },
			["Dankenstein|lei-shen"] = { 0, 1, -5, 1011 },
			["Dankshots|lei-shen"] = { 0, 1, -6, 996 },
			["Drogon|immerseus"] = { 0, 1, -4, 1068 },
			["Hewters|lei-shen"] = { 0, 1, -6, 396 },
			["Larvá|raden"] = { 0, 1, -13, 756 },
			["Pzychoze|lei-shen"] = { 0, 1, -11, 576 },
			["Strikebike|pagle"] = { 0, 1, 0, 955 },
		},
	},
}

