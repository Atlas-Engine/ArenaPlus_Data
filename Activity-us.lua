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
	built = 1798149586,
	builtText = "2026-12-24 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Cconsequence|raden"] = { 1, 0, 8, 36 },
			["Knucklès|pagle"] = { 0, 1, -15, 36 },
			["Miposhká|lei-shen"] = { 0, 1, 0, 36 },
			["Mythologic|nazgrim"] = { 1, 0, 15, 36 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Cconsequence|raden"] = { 1, 0, 8, 36 },
			["Knucklès|pagle"] = { 0, 1, -15, 36 },
			["Miposhká|lei-shen"] = { 0, 1, 0, 36 },
			["Mythologic|nazgrim"] = { 1, 0, 15, 36 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Absolutzero|nazgrim"] = { 3, 0, 19, 189 },
			["Cconsequence|raden"] = { 1, 0, 8, 36 },
			["Knucklès|pagle"] = { 0, 1, -15, 36 },
			["Miposhká|lei-shen"] = { 0, 1, 0, 36 },
			["Mythologic|nazgrim"] = { 1, 0, 15, 36 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Absolutzero|nazgrim"] = { 3, 0, 19, 189 },
			["Bouddha|raden"] = { 2, 0, 14, 576 },
			["Gooseus|pagle"] = { 2, 0, 25, 649 },
			["Skeletonzx|galakras"] = { 0, 2, -25, 576 },
			["Cconsequence|raden"] = { 1, 0, 8, 36 },
			["Hewters|lei-shen"] = { 0, 1, -6, 576 },
			["Knucklès|pagle"] = { 0, 1, -15, 36 },
			["Miposhká|lei-shen"] = { 0, 1, 0, 36 },
			["Mythologic|nazgrim"] = { 1, 0, 15, 36 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 37, 10, 104, 821 },
			["Virtuoso|raden"] = { 37, 10, 104, 822 },
			["Atreyuz|galakras"] = { 12, 9, 14, 936 },
			["Dankenbrew|lei-shen"] = { 12, 9, -1, 936 },
			["Miposhká|lei-shen"] = { 7, 9, 102, 36 },
			["Naïlo|galakras"] = { 7, 7, 154, 891 },
			["Drewwd|nazgrim"] = { 7, 6, 13, 1028 },
			["Lukehunts|nazgrim"] = { 7, 6, -9, 1027 },
			["Dásh|nazgrim"] = { 3, 7, -23, 936 },
			["Lukexl|nazgrim"] = { 3, 7, -28, 936 },
			["Bichsluvsosa|pagle"] = { 4, 5, 6, 905 },
			["Dankorbs|pagle"] = { 4, 5, 12, 1089 },
			["Fingerplay|galakras"] = { 5, 4, 31, 1116 },
			["Gigawimpx|raden"] = { 4, 5, 32, 1077 },
			["Lukangaruko|pagle"] = { 1, 8, -16, 936 },
			["Nuzzles|raden"] = { 2, 7, -54, 888 },
			["Sadarade|raden"] = { 2, 7, -60, 887 },
			["Sponsorx|pagle"] = { 5, 4, -31, 1098 },
			["Stattic|arugal-au"] = { 1, 7, -81, 789 },
			["Twangly|pagle"] = { 3, 5, -27, 1019 },
			["Ynweaver|nazgrim"] = { 1, 7, -70, 756 },
			["Butthuff|pagle"] = { 1, 6, -27, 979 },
			["Totemzz|immerseus"] = { 4, 3, 61, 1199 },
			["Nurfthemonk|raden"] = { 4, 2, 20, 936 },
			["Piratepete|raden"] = { 5, 1, 95, 756 },
			["Bagelcave|nazgrim"] = { 1, 4, -24, 964 },
			["Forbes|pagle"] = { 1, 4, -39, 961 },
			["Nøved|pagle"] = { 3, 2, 37, 1116 },
			["Theweave|raden"] = { 4, 1, 12, 1024 },
			["Xander|raden"] = { 4, 1, 15, 1022 },
			["Moneymay|pagle"] = { 2, 2, -6, 1147 },
			["Xcen|raden"] = { 1, 3, 22, 1143 },
			["Absolutzero|nazgrim"] = { 3, 0, 19, 189 },
			["Bbatta|pagle"] = { 0, 3, 0, 1196 },
			["Bouddha|raden"] = { 3, 0, 18, 576 },
			["Daburghcuz|pagle"] = { 0, 3, -22, 1262 },
			["Killstrike|immerseus"] = { 0, 3, -15, 1262 },
			["Brètt|raden"] = { 1, 1, 23, 756 },
			["Creamytotem|galakras"] = { 0, 2, 0, 1033 },
			["Gooseus|pagle"] = { 2, 0, 25, 649 },
			["Hustlehard|pagle"] = { 0, 2, 0, 875 },
			["Juliuscaesar|pagle"] = { 2, 0, 31, 756 },
			["Lokopoko|pagle"] = { 0, 2, 0, 945 },
			["Poizøønzx|galakras"] = { 1, 1, 7, 756 },
			["Reflex|raden"] = { 1, 1, 5, 1102 },
			["Skeletonzx|galakras"] = { 0, 2, -25, 576 },
			["Statticw|arugal-au"] = { 2, 0, 28, 891 },
			["Cconsequence|raden"] = { 1, 0, 8, 36 },
			["Champmage|raden"] = { 1, 0, 10, 950 },
			["Dankenstein|lei-shen"] = { 0, 1, -5, 1191 },
			["Dankshots|lei-shen"] = { 0, 1, -6, 1176 },
			["Drogon|immerseus"] = { 0, 1, -4, 1248 },
			["Hewters|lei-shen"] = { 0, 1, -6, 576 },
			["Knucklès|pagle"] = { 0, 1, -15, 36 },
			["Larvá|raden"] = { 0, 1, -13, 936 },
			["Mythologic|nazgrim"] = { 1, 0, 15, 36 },
			["Pzychoze|lei-shen"] = { 0, 1, -11, 756 },
			["Strikebike|pagle"] = { 0, 1, 0, 1135 },
		},
	},
}

