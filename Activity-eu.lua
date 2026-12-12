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
	built = 1797069628,
	builtText = "2026-12-12 05:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Commitment|shekzeer"] = { 9, 1, 62, 673 },
			["Betix|shekzeer"] = { 0, 3, -13, 707 },
			["Plåýbøt|shekzeer"] = { 2, 1, -5, 647 },
			["Fatorbz|shekzeer"] = { 0, 2, -14, 647 },
			["Karnex|shekzeer"] = { 1, 1, 0, 647 },
			["Keyoo|shekzeer"] = { 1, 1, 9, 712 },
			["Tenex|norushen"] = { 0, 2, -2, 708 },
			["Dahshi|shekzeer"] = { 0, 1, -3, 647 },
			["Dogfight|shekzeer"] = { 1, 0, 18, 647 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Камбрес|flamegor"] = { 13, 13, 133, 827 },
			["Ягаа|flamegor"] = { 13, 13, 133, 827 },
			["Tastemydmg|shekzeer"] = { 4, 10, -33, 858 },
			["Tyralíon|shekzeer"] = { 4, 10, -33, 857 },
			["Missisclone|shekzeer"] = { 9, 4, 52, 884 },
			["Bobbysta|auberdine"] = { 6, 6, 2, 902 },
			["Commitment|shekzeer"] = { 9, 1, 62, 673 },
			["Hapless|everlook"] = { 5, 4, 14, 741 },
			["Lemurians|garalon"] = { 2, 7, -30, 950 },
			["Ngmi|shekzeer"] = { 7, 2, -2, 827 },
			["Plåýßøt|shekzeer"] = { 7, 2, -2, 827 },
			["Seera|shekzeer"] = { 5, 4, 11, 976 },
			["Sharral|norushen"] = { 5, 4, 9, 980 },
			["Sírpressheal|auberdine"] = { 5, 4, 23, 741 },
			["Ceendare|auberdine"] = { 0, 8, -10, 1010 },
			["Thepríest|mirage-raceway"] = { 5, 3, 29, 760 },
			["Umbrás|auberdine"] = { 5, 3, 61, 902 },
			["Прокнула|flamegor"] = { 8, 0, 29, 1007 },
			["Шаманнутая|flamegor"] = { 8, 0, 32, 1083 },
			["Cherryontop|shekzeer"] = { 4, 3, 39, 827 },
			["Smashbangz|shekzeer"] = { 4, 3, 62, 794 },
			["Bachna|shekzeer"] = { 2, 3, 16, 886 },
			["Ineo|shekzeer"] = { 2, 3, -4, 921 },
			["Angrycubanx|shekzeer"] = { 4, 0, 12, 1022 },
			["Bàdcát|auberdine"] = { 1, 3, -5, 943 },
			["Huanita|shekzeer"] = { 2, 2, -1, 878 },
			["Sangore|auberdine"] = { 0, 4, -11, 1007 },
			["Tackiella|shekzeer"] = { 2, 2, -1, 878 },
			["Савона|flamegor"] = { 1, 3, -21, 935 },
			["Хишнык|flamegor"] = { 2, 2, 20, 827 },
			["Ябо|flamegor"] = { 2, 2, 20, 1007 },
			["Betix|shekzeer"] = { 0, 3, -13, 707 },
			["Plåýbøt|shekzeer"] = { 2, 1, -5, 647 },
			["Qwanya|shekzeer"] = { 3, 0, 12, 1025 },
			["Ruzha|shekzeer"] = { 2, 1, -5, 793 },
			["Cavitonnee|everlook"] = { 2, 0, 11, 729 },
			["Fatorbz|shekzeer"] = { 0, 2, -14, 647 },
			["Fiftyzen|everlook"] = { 2, 0, 11, 729 },
			["Gódx|shekzeer"] = { 1, 1, -3, 808 },
			["Jrabbit|shekzeer"] = { 0, 2, -7, 807 },
			["Karnex|shekzeer"] = { 1, 1, 0, 647 },
			["Keyoo|shekzeer"] = { 1, 1, 9, 712 },
			["Liajin|shekzeer"] = { 1, 1, 3, 807 },
			["Mists|shekzeer"] = { 2, 0, 4, 892 },
			["Tenex|norushen"] = { 0, 2, -2, 708 },
			["Bláckwarrior|shekzeer"] = { 1, 0, 3, 1007 },
			["Dahshi|shekzeer"] = { 0, 1, -3, 647 },
			["Dogfight|shekzeer"] = { 1, 0, 18, 647 },
			["Knouckouds|auberdine"] = { 0, 1, -8, 746 },
			["Satåntrapbot|shekzeer"] = { 1, 0, 1, 934 },
			["Vercettixx|shekzeer"] = { 1, 0, 3, 934 },
			["Woodsboro|auberdine"] = { 0, 1, -8, 747 },
		},
		[2] = {
			["Doublecheese|shekzeer"] = { 2, 2, 48, 1234 },
			["Frannkytv|shekzeer"] = { 2, 2, 43, 1206 },
			["Kream|shekzeer"] = { 2, 2, 192, 1007 },
			["Цианидвектор|flamegor"] = { 2, 2, 33, 1235 },
			["Srtwhippa|everlook"] = { 2, 1, 48, 1235 },
		},
	},
}

