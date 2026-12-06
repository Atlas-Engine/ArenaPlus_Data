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
	built = 1796587209,
	builtText = "2026-12-06 03:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Cvs|raden"] = { 3, 0, 26, 24 },
			["Poizøønzx|galakras"] = { 3, 0, 9, 54 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Møonxz|raden"] = { 0, 4, -16, 93 },
			["Sashastorm|pagle"] = { 0, 4, -8, 105 },
			["Thughero|raden"] = { 4, 0, 10, 105 },
			["Cvs|raden"] = { 3, 0, 26, 24 },
			["Poizøønzx|galakras"] = { 3, 0, 9, 54 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Møonxz|raden"] = { 0, 4, -16, 93 },
			["Protmain|raden"] = { 4, 0, 4, 206 },
			["Sashastorm|pagle"] = { 0, 4, -8, 105 },
			["Thughero|raden"] = { 4, 0, 10, 105 },
			["Cvs|raden"] = { 3, 0, 26, 24 },
			["Poizøønzx|galakras"] = { 3, 0, 9, 54 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ynweaver|nazgrim"] = { 8, 16, 32, 645 },
			["Stattic|arugal-au"] = { 8, 12, -12, 646 },
			["Roaches|raden"] = { 5, 14, -30, 686 },
			["Thughero|raden"] = { 14, 0, 72, 105 },
			["Zuragoo|pagle"] = { 9, 3, 61, 465 },
			["Branco|raden"] = { 10, 1, 35, 645 },
			["Statticdr|arugal-au"] = { 10, 0, 47, 521 },
			["Sashastorm|pagle"] = { 0, 8, -26, 105 },
			["Fierydeath|immerseus"] = { 3, 3, 54, 465 },
			["Guanyîn|raden"] = { 5, 1, 28, 694 },
			["Juicedaddy|pagle"] = { 5, 1, 28, 652 },
			["Lunchmeat|nazgrim"] = { 6, 0, 81, 465 },
			["Bigfighterx|pagle"] = { 3, 2, 39, 647 },
			["Riptd|raden"] = { 2, 3, 46, 684 },
			["Trapfiendx|raden"] = { 2, 3, -7, 694 },
			["Møonxz|raden"] = { 0, 4, -16, 93 },
			["Protmain|raden"] = { 4, 0, 4, 206 },
			["Cvs|raden"] = { 3, 0, 26, 24 },
			["Poizøønzx|galakras"] = { 3, 0, 9, 54 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Roaches|raden"] = { 15, 21, 17, 686 },
			["Regd|nazgrim"] = { 17, 14, 868, 1145 },
			["Zuragoo|pagle"] = { 19, 12, 92, 465 },
			["Arator|nazgrim"] = { 15, 13, 795, 1145 },
			["Natalia|raden"] = { 9, 16, 27, 1015 },
			["Stattic|arugal-au"] = { 8, 16, -49, 646 },
			["Ynweaver|nazgrim"] = { 8, 16, 32, 645 },
			["Sashastorm|pagle"] = { 7, 15, 1, 105 },
			["Lunchmeat|nazgrim"] = { 13, 6, 88, 465 },
			["Cvs|raden"] = { 13, 1, 244, 24 },
			["Deedaniels|raden"] = { 3, 11, -41, 1005 },
			["Fatguccimane|raden"] = { 7, 7, 82, 804 },
			["Iemon|raden"] = { 7, 7, 41, 789 },
			["Thughero|raden"] = { 14, 0, 72, 105 },
			["Dohrow|pagle"] = { 1, 11, -57, 870 },
			["Electabuzz|raden"] = { 6, 6, 1, 1005 },
			["Guanyîn|raden"] = { 10, 2, 51, 694 },
			["Juicedaddy|pagle"] = { 10, 2, 51, 652 },
			["Phöoba|pagle"] = { 1, 11, -62, 871 },
			["Pisch|arugal-au"] = { 8, 4, 12, 912 },
			["Branco|raden"] = { 10, 1, 35, 645 },
			["Hairyarms|raden"] = { 10, 1, 111, 1090 },
			["Musician|raden"] = { 7, 4, 18, 741 },
			["Stealurgirl|raden"] = { 7, 4, 18, 733 },
			["Daburghcuz|pagle"] = { 10, 0, 33, 1291 },
			["Dankorbs|pagle"] = { 5, 5, 28, 877 },
			["Imperïa|pagle"] = { 3, 7, -57, 1066 },
			["Killstrike|immerseus"] = { 10, 0, 68, 1316 },
			["Statt|arugal-au"] = { 5, 5, 13, 884 },
			["Statticdr|arugal-au"] = { 10, 0, 47, 521 },
			["Vseraphim|immerseus"] = { 3, 7, -57, 1066 },
			["Bdb|pagle"] = { 3, 6, 63, 1005 },
			["Dèèdaniels|lei-shen"] = { 5, 4, 89, 1037 },
			["Ganggangg|immerseus"] = { 5, 4, 0, 1220 },
			["Leddyx|pagle"] = { 5, 4, -9, 1218 },
			["Marathonpro|pagle"] = { 3, 6, 60, 825 },
			["Rëyy|raden"] = { 5, 4, 20, 1005 },
			["Teatable|raden"] = { 7, 2, -9, 763 },
			["Chotter|pagle"] = { 3, 4, 26, 868 },
			["Concencrapes|pagle"] = { 3, 3, 6, 906 },
			["Fierydeath|immerseus"] = { 3, 3, 54, 465 },
			["Lichkinng|pagle"] = { 2, 4, 8, 888 },
			["Møønzx|galakras"] = { 6, 0, 20, 1422 },
			["Nikotina|galakras"] = { 3, 3, -8, 1365 },
			["Pinguisulina|galakras"] = { 3, 3, 11, 1365 },
			["Sponsor|raden"] = { 6, 0, 20, 1005 },
			["Tharealnerds|pagle"] = { 3, 3, 12, 892 },
			["Yagus|raden"] = { 3, 3, 59, 1005 },
			["Youcutebb|raden"] = { 6, 0, 24, 1005 },
			["Bigfighterx|pagle"] = { 3, 2, 39, 647 },
			["Codiplay|pagle"] = { 1, 4, -24, 901 },
			["Horniaf|pagle"] = { 2, 3, -12, 825 },
			["Riptd|raden"] = { 2, 3, 46, 684 },
			["Shieldzx|lei-shen"] = { 4, 1, 52, 876 },
			["Tochinoshin|galakras"] = { 1, 4, -30, 1185 },
			["Trapfiendx|raden"] = { 2, 3, -7, 694 },
			["Bamboi|pagle"] = { 1, 3, -25, 1317 },
			["Bouddha|raden"] = { 4, 0, 48, 939 },
			["Garnaby|pagle"] = { 1, 3, -3, 1316 },
			["Ihuntyourmum|arugal-au"] = { 4, 0, 22, 1190 },
			["Møonxz|raden"] = { 0, 4, -16, 93 },
			["Ohmsnothing|galakras"] = { 1, 3, 8, 1209 },
			["Protmain|raden"] = { 4, 0, 4, 206 },
			["Psicotic|galakras"] = { 1, 3, 3, 1260 },
			["Tomtwocox|raden"] = { 4, 0, 6, 1213 },
			["Äñtòñçhígûrh|raden"] = { 3, 0, 27, 795 },
			["Blankisa|raden"] = { 1, 2, 1, 1052 },
			["Dunkyb|raden"] = { 3, 0, 17, 914 },
			["Lockiecan|pagle"] = { 3, 0, 41, 1365 },
			["Lukew|pagle"] = { 1, 2, -21, 1148 },
			["Palalazy|pagle"] = { 0, 3, -15, 825 },
			["Poizøønzx|galakras"] = { 3, 0, 9, 54 },
			["Virtuoso|raden"] = { 3, 0, 27, 795 },
			["Yuriyumi|raden"] = { 3, 0, 11, 935 },
			["Bàng|galakras"] = { 2, 0, 11, 1317 },
			["Cconsequence|raden"] = { 2, 0, 6, 1395 },
			["Chumpele|raden"] = { 2, 0, 25, 871 },
			["Cobrä|pagle"] = { 2, 0, 6, 781 },
			["Dêêdaniels|lei-shen"] = { 1, 1, 17, 1071 },
			["Feraldruidd|arugal-au"] = { 0, 2, 0, 1073 },
			["Skeletonzx|galakras"] = { 2, 0, 4, 1395 },
			["Skrylur|pagle"] = { 2, 0, 6, 781 },
			["Sponsorx|raden"] = { 2, 0, 46, 870 },
			["Boltboy|raden"] = { 1, 0, 6, 1022 },
			["Fingerplay|galakras"] = { 0, 1, -4, 962 },
			["Zertraproze|immerseus"] = { 0, 1, -7, 1005 },
		},
	},
}

