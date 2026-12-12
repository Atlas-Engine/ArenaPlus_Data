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
	built = 1797058835,
	builtText = "2026-12-12 02:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Камбрес|flamegor"] = { 9, 12, 83, 648 },
			["Ягаа|flamegor"] = { 9, 12, 83, 648 },
			["Tastemydmg|shekzeer"] = { 4, 10, -33, 679 },
			["Tyralíon|shekzeer"] = { 4, 10, -33, 677 },
			["Missisclone|shekzeer"] = { 9, 4, 52, 704 },
			["Commitment|shekzeer"] = { 9, 1, 62, 493 },
			["Hapless|everlook"] = { 5, 4, 14, 562 },
			["Ngmi|shekzeer"] = { 7, 2, -2, 648 },
			["Plåýßøt|shekzeer"] = { 7, 2, -2, 648 },
			["Sírpressheal|auberdine"] = { 5, 4, 23, 562 },
			["Thepríest|mirage-raceway"] = { 5, 3, 29, 580 },
			["Cherryontop|shekzeer"] = { 4, 3, 39, 648 },
			["Smashbangz|shekzeer"] = { 4, 3, 62, 614 },
			["Bachna|shekzeer"] = { 2, 3, 16, 707 },
			["Huanita|shekzeer"] = { 2, 2, -1, 698 },
			["Tackiella|shekzeer"] = { 2, 2, -1, 698 },
			["Betix|shekzeer"] = { 0, 3, -13, 527 },
			["Plåýbøt|shekzeer"] = { 2, 1, -5, 468 },
			["Ruzha|shekzeer"] = { 2, 1, -5, 613 },
			["Cavitonnee|everlook"] = { 2, 0, 11, 549 },
			["Fatorbz|shekzeer"] = { 0, 2, -14, 468 },
			["Fiftyzen|everlook"] = { 2, 0, 11, 549 },
			["Gódx|shekzeer"] = { 1, 1, -3, 628 },
			["Jrabbit|shekzeer"] = { 0, 2, -7, 627 },
			["Karnex|shekzeer"] = { 1, 1, 0, 468 },
			["Keyoo|shekzeer"] = { 1, 1, 9, 532 },
			["Liajin|shekzeer"] = { 1, 1, 3, 627 },
			["Mists|shekzeer"] = { 2, 0, 4, 712 },
			["Tenex|norushen"] = { 0, 2, -2, 528 },
			["Dahshi|shekzeer"] = { 0, 1, -3, 468 },
			["Dogfight|shekzeer"] = { 1, 0, 18, 468 },
			["Knouckouds|auberdine"] = { 0, 1, -8, 566 },
			["Woodsboro|auberdine"] = { 0, 1, -8, 567 },
			["Хишнык|flamegor"] = { 0, 1, 0, 648 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Камбрес|flamegor"] = { 13, 13, 133, 648 },
			["Ягаа|flamegor"] = { 13, 13, 133, 648 },
			["Tastemydmg|shekzeer"] = { 4, 10, -33, 679 },
			["Tyralíon|shekzeer"] = { 4, 10, -33, 677 },
			["Missisclone|shekzeer"] = { 9, 4, 52, 704 },
			["Bobbysta|auberdine"] = { 6, 6, 2, 722 },
			["Commitment|shekzeer"] = { 9, 1, 62, 493 },
			["Hapless|everlook"] = { 5, 4, 14, 562 },
			["Lemurians|garalon"] = { 2, 7, -30, 770 },
			["Ngmi|shekzeer"] = { 7, 2, -2, 648 },
			["Plåýßøt|shekzeer"] = { 7, 2, -2, 648 },
			["Seera|shekzeer"] = { 5, 4, 11, 796 },
			["Sharral|norushen"] = { 5, 4, 9, 800 },
			["Sírpressheal|auberdine"] = { 5, 4, 23, 562 },
			["Ceendare|auberdine"] = { 0, 8, -10, 830 },
			["Thepríest|mirage-raceway"] = { 5, 3, 29, 580 },
			["Umbrás|auberdine"] = { 5, 3, 61, 722 },
			["Прокнула|flamegor"] = { 8, 0, 29, 828 },
			["Шаманнутая|flamegor"] = { 8, 0, 32, 903 },
			["Cherryontop|shekzeer"] = { 4, 3, 39, 648 },
			["Smashbangz|shekzeer"] = { 4, 3, 62, 614 },
			["Bachna|shekzeer"] = { 2, 3, 16, 707 },
			["Ineo|shekzeer"] = { 2, 3, -4, 741 },
			["Angrycubanx|shekzeer"] = { 4, 0, 12, 842 },
			["Bàdcát|auberdine"] = { 1, 3, -5, 763 },
			["Huanita|shekzeer"] = { 2, 2, -1, 698 },
			["Sangore|auberdine"] = { 0, 4, -11, 828 },
			["Tackiella|shekzeer"] = { 2, 2, -1, 698 },
			["Савона|flamegor"] = { 1, 3, -21, 755 },
			["Хишнык|flamegor"] = { 2, 2, 20, 648 },
			["Ябо|flamegor"] = { 2, 2, 20, 828 },
			["Betix|shekzeer"] = { 0, 3, -13, 527 },
			["Plåýbøt|shekzeer"] = { 2, 1, -5, 468 },
			["Qwanya|shekzeer"] = { 3, 0, 12, 846 },
			["Ruzha|shekzeer"] = { 2, 1, -5, 613 },
			["Cavitonnee|everlook"] = { 2, 0, 11, 549 },
			["Fatorbz|shekzeer"] = { 0, 2, -14, 468 },
			["Fiftyzen|everlook"] = { 2, 0, 11, 549 },
			["Gódx|shekzeer"] = { 1, 1, -3, 628 },
			["Jrabbit|shekzeer"] = { 0, 2, -7, 627 },
			["Karnex|shekzeer"] = { 1, 1, 0, 468 },
			["Keyoo|shekzeer"] = { 1, 1, 9, 532 },
			["Liajin|shekzeer"] = { 1, 1, 3, 627 },
			["Mists|shekzeer"] = { 2, 0, 4, 712 },
			["Tenex|norushen"] = { 0, 2, -2, 528 },
			["Bláckwarrior|shekzeer"] = { 1, 0, 3, 828 },
			["Dahshi|shekzeer"] = { 0, 1, -3, 468 },
			["Dogfight|shekzeer"] = { 1, 0, 18, 468 },
			["Knouckouds|auberdine"] = { 0, 1, -8, 566 },
			["Satåntrapbot|shekzeer"] = { 1, 0, 1, 754 },
			["Vercettixx|shekzeer"] = { 1, 0, 3, 754 },
			["Woodsboro|auberdine"] = { 0, 1, -8, 567 },
		},
		[2] = {
			["Doublecheese|shekzeer"] = { 2, 2, 48, 1054 },
			["Frannkytv|shekzeer"] = { 2, 2, 43, 1026 },
			["Kream|shekzeer"] = { 2, 2, 192, 828 },
			["Цианидвектор|flamegor"] = { 2, 2, 33, 1055 },
			["Srtwhippa|everlook"] = { 2, 1, 48, 1055 },
		},
	},
}

