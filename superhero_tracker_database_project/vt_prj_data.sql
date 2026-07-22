-- Kötü Adamlar
INSERT INTO public.kotu_adam (kotu_adam_id, kotu_adam_ad, kotu_adam_tehdit_seviyesi, kotu_adam_koken) VALUES 
(1, 'Sokak Çetesi', 1, 'Marvel'), (2, 'Hırsızlar', 1, 'DC'), (3, 'Kaçakçılar', 1, 'Marvel'), (4, 'Kapkaççı Çetesi', 1, 'DC'),
(5, 'Shocker', 2, 'Marvel'), (6, 'Kite Man', 2, 'DC'), (7, 'Rhino', 2, 'Marvel'), (8, 'Harley Quinn', 2, 'DC'),
(9, 'Green Goblin', 3, 'Marvel'), (10, 'Deadshot', 3, 'DC'), (11, 'Doc Ock', 3, 'Marvel'), (12, 'Bane', 3, 'DC'),
(13, 'Venom', 4, 'Marvel'), (14, 'Joker', 4, 'DC'), (15, 'Loki', 4, 'Marvel'), (16, 'Lex Luthor', 4, 'DC'),
(17, 'Thanos', 5, 'Marvel'), (18, 'Darkseid', 5, 'DC'), (19, 'Magneto', 5, 'Marvel'), (20, 'Doomsday', 5, 'DC');
SELECT pg_catalog.setval('public.kotu_adam_kotu_adam_id_seq', 20, true);

-- Kritikler
INSERT INTO public.kritikler (kritik_id, kritik_ad, kritik_eski_kahraman_ismi, uzmanlik_alani, kritik_koken, e_posta, sifre) VALUES 
(1, 'Nick Fury', 'Fury', 'Marvel S.H.I.E.L.D.', 'Marvel', 'nick@shield.com', '123'), (2, 'Bruce Wayne', 'Batman', 'DC Dedektiflik', 'DC', 'bruce@wayne.com', '123'),
(3, 'Charles Xavier', 'X', 'Marvel Zihin', 'Marvel', 'charles@xmen.com', '123'), (4, 'James Gordon', 'Gordon', 'DC Şehir Suçları', 'DC', 'james@gcpd.com', '123'),
(5, 'Steve Rogers', 'Cap', 'Marvel Strateji', 'Marvel', 'steve@shield.com', '123'), (6, 'Alfred', 'Ajan A', 'DC Lojistik', 'DC', 'alfred@wayne.com', '123'),
(7, 'Hank Pym', 'Antman', 'Marvel Bilim', 'Marvel', 'hank@pym.com', '123'), (8, 'Jay Garrick', 'Flash1', 'DC Hız', 'DC', 'jay@flash.com', '123'),
(9, 'Coulson', 'Phil', 'Marvel Saha', 'Marvel', 'phil@shield.com', '123'), (10, 'Alan Scott', 'Lantern1', 'DC Kozmik', 'DC', 'alan@lantern.com', '123');
SELECT pg_catalog.setval('public.kritikler_kritik_id_seq', 10, true);

-- Kahramanlar
INSERT INTO public.super_kahraman (hero_id, hero_ad, hero_yas, hero_konum, hero_super_guc, hero_memnuniyet_puani, hero_guc_puani, hero_koken, hero_e_posta, hero_sifre) VALUES 
(1, 'Spider-Man', 22, 'NY', 'Ağ', 4.5, 30, 'Marvel', 'spidey@stark.com', '123'), (2, 'Iron Man', 40, 'Malibu', 'Zırh', 4.0, 80, 'Marvel', 'tony@stark.com', '123'),
(3, 'Captain America', 105, 'Brooklyn', 'Güç', 4.8, 75, 'Marvel', 'cap@avengers.com', '123'), (4, 'Thor', 1500, 'Asgard', 'Yıldırım', 4.2, 95, 'Marvel', 'thor@asgard.com', '123'),
(5, 'Black Widow', 32, 'Moskova', 'Dövüş', 4.7, 50, 'Marvel', 'nat@shield.com', '123'), (6, 'Hulk', 45, 'Dayton', 'Öfke', 3.0, 100, 'Marvel', 'hulk@banner.com', '123'),
(7, 'Wolverine', 137, 'Alberta', 'Pençe', 3.9, 85, 'Marvel', 'logan@xmen.com', '123'), (8, 'Scarlet Witch', 30, 'Westview', 'Büyü', 4.1, 95, 'Marvel', 'wanda@avengers.com', '123'),
(9, 'Doctor Strange', 42, 'NY', 'Mistik', 4.4, 90, 'Marvel', 'strange@kamar.com', '123'), (10, 'Daredevil', 32, 'HK', 'Duyu', 4.6, 45, 'Marvel', 'matt@law.com', '123'),
(11, 'Batman', 35, 'Gotham', 'Zeka', 4.9, 85, 'DC', 'bat@wayne.com', '123'), (12, 'Superman', 35, 'Metropolis', 'Uçma', 5.0, 100, 'DC', 'super@daily.com', '123'),
(13, 'Wonder Woman', 800, 'Themyscira', 'Güç', 4.8, 98, 'DC', 'diana@amazon.com', '123'), (14, 'The Flash', 28, 'Central', 'Hız', 4.3, 88, 'DC', 'flash@ccpd.com', '123'),
(15, 'Green Lantern', 33, 'Coast', 'Yüzük', 4.2, 82, 'DC', 'hal@oa.com', '123'), (16, 'Aquaman', 35, 'Atlantis', 'Deniz', 4.0, 78, 'DC', 'arthur@atlantis.com', '123'),
(17, 'Nightwing', 25, 'Blüdhaven', 'Akrobasi', 4.7, 60, 'DC', 'dick@wayne.com', '123'), (18, 'Shazam', 15, 'Fawcett', 'Sihir', 4.5, 92, 'DC', 'billy@magic.com', '123'),
(19, 'Cyborg', 24, 'Detroit', 'Tekno', 4.1, 70, 'DC', 'vic@labs.com', '123'), (20, 'Robin', 16, 'Gotham', 'Dövüş', 4.2, 35, 'DC', 'robin@wayne.com', '123');
SELECT pg_catalog.setval('public.super_kahraman_hero_id_seq', 20, true);

-- Görevler
INSERT INTO public.gorev (gorev_id, gorev_konum, gorev_tehdit_seviyesi, gorev_evren, gorev_kotu_adam_id, gorev_basari_durumu, gorev_hero_id, gorev_kritik_id, gorev_basari_puani, gorev_aciklama) VALUES 
-- Daha Önce Tamamlanmış
(1, 'Müze', 2, 'Marvel', 3, 'başarılı', 1, 1, 4, 'Ağla yakaladın.'), (2, 'Fabrika', 2, 'Marvel', 4, 'başarılı', 2, 3, 5, 'Zırhınla ezdin.'),
(3, 'Oscorp', 3, 'Marvel', 9, 'başarılı', 3, 5, 5, 'Kalkanla durdurdun.'), (4, 'Saray', 5, 'Marvel', 17, 'başarılı', 4, 1, 4, 'Yıldırımla yaktın.'),
(5, 'Liman', 1, 'Marvel', 1, 'başarılı', 5, 9, 5, 'Sessizce hallettin.'), (6, 'Şehir', 4, 'Marvel', 15, 'başarılı', 6, 3, 4, 'Büyüyle sildin.'),
(7, 'Üs', 5, 'Marvel', 19, 'başarılı', 7, 1, 3, 'Yumrukla kırdın.'), (8, 'Orman', 4, 'Marvel', 13, 'başarılı', 8, 3, 4, 'Pençeyle ayırdın.'),
(9, 'Çatı', 3, 'Marvel', 11, 'başarılı', 9, 2, 5, 'Gerçekliği büktün.'), (10, 'Sokak', 1, 'Marvel', 1, 'başarılı', 10, 5, 4, 'Karanlıkta avladın.'),
(11, 'GCPD', 4, 'DC', 14, 'başarılı', 11, 2, 5, 'Bombayı bozdun.'), (12, 'Merkez', 5, 'DC', 18, 'başarılı', 12, 4, 5, 'Gözlerinle durdurdun.'),
(13, 'Ada', 5, 'DC', 20, 'başarılı', 13, 6, 4, 'Kementle attın.'), (14, 'Banka', 2, 'DC', 6, 'başarılı', 14, 8, 4, 'Hızla yakaladın.'),
(15, 'Batarya', 5, 'DC', 18, 'başarılı', 15, 10, 3, 'Kalkanla tuttun.'), (16, 'Tesis', 3, 'DC', 12, 'başarılı', 16, 4, 4, 'Hortumu kestin.'),
(17, 'Kulüp', 2, 'DC', 8, 'başarılı', 17, 7, 5, 'Çekici havada kaptın.'), (18, 'Baraj', 4, 'DC', 16, 'başarılı', 18, 10, 4, 'Robotları yaktın.'),
(19, 'Lab', 3, 'DC', 10, 'başarılı', 19, 6, 4, 'Hackleyip durdurdun.'), (20, 'Yetimhane', 1, 'DC', 2, 'başarılı', 20, 7, 4, 'Gizlice paketledin.');

-- Aktif Görevler
-- Marvel Tehdit Seviyesi 1
INSERT INTO public.gorev (gorev_id, gorev_konum, gorev_tehdit_seviyesi, gorev_evren, gorev_kotu_adam_id, gorev_basari_durumu, gorev_aciklama) VALUES 
(21, 'Manhattan Hal', 1, 'Marvel', 1, 'devam ediyor', 'Haraç kesiliyor.'), (22, 'Bronx Okulu', 1, 'Marvel', 1, 'devam ediyor', 'Hırsızlık ihbarı.'), 
(23, 'Queens Metro', 1, 'Marvel', 3, 'devam ediyor', 'Serseriler var.'), (24, 'Central Park', 1, 'Marvel', 1, 'devam ediyor', 'Kapkaç vakası.'),
(25, 'Brooklyn Depo', 1, 'Marvel', 3, 'devam ediyor', 'Kilidi zorluyorlar.'), (26, 'Staten Liman', 1, 'Marvel', 1, 'devam ediyor', 'Kaçak yükleme.'),
(27, 'Harlem Sokak', 1, 'Marvel', 3, 'devam ediyor', 'Çete kavgası.'), (28, 'Hell Kitchen', 1, 'Marvel', 1, 'devam ediyor', 'Bakkal soygunu.'),
-- Marvel Tehdit Seviyesi 2
(29, 'Para Kasası', 2, 'Marvel', 5, 'devam ediyor', 'Shocker saldırıyor.'), (30, 'Roxxon Fab.', 2, 'Marvel', 7, 'devam ediyor', 'Rhino duvarı yıktı.'),
(31, 'Banka Giriş', 2, 'Marvel', 5, 'devam ediyor', 'Kasayı açıyorlar.'), (32, 'Lab Baskını', 2, 'Marvel', 7, 'devam ediyor', 'İlaçları çalıyor.'),
(33, 'Arşiv Kulesi', 2, 'Marvel', 5, 'devam ediyor', 'Dosyaları yakıyor.'), (34, 'Tarih Müzesi', 2, 'Marvel', 7, 'devam ediyor', 'Eserleri kırıyor.'),
(35, 'Metro Rayı', 2, 'Marvel', 5, 'devam ediyor', 'Hattı bozdu.'), (36, 'Brooklyn Köp.', 2, 'Marvel', 7, 'devam ediyor', 'Trafiği durdurdu.'),
-- Marvel Tehdit Seviyesi 3
(37, 'Oscorp Katı', 3, 'Marvel', 9, 'devam ediyor', 'Goblin rehineleri.'), (38, 'Fisk Sunucu', 3, 'Marvel', 11, 'devam ediyor', 'Ağı çökertiyor.'),
(39, 'Bugle Ofis', 3, 'Marvel', 9, 'devam ediyor', 'Gazeteciler rehin.'), (40, 'SHIELD Radar', 3, 'Marvel', 11, 'devam ediyor', 'Radarı bozdu.'),
(41, 'Midtown Lise', 3, 'Marvel', 9, 'devam ediyor', 'Bombalar atıldı.'), (42, 'Times Meydan', 3, 'Marvel', 11, 'devam ediyor', 'Kollar saldırıyor.'),
(43, 'Liman Vinci', 3, 'Marvel', 9, 'devam ediyor', 'Vinci devirdi.'), (44, 'Raft Kapısı', 3, 'Marvel', 11, 'devam ediyor', 'Kaçış başladı.'),
-- Marvel Tehdit Seviyesi 4
(45, 'Sanctum Giriş', 4, 'Marvel', 13, 'devam ediyor', 'Venom mühürleri söktü.'), (46, 'Helicarrier', 4, 'Marvel', 15, 'devam ediyor', 'Loki motoru yaktı.'),
(47, 'Avengers Kul.', 4, 'Marvel', 13, 'devam ediyor', 'Binayı sardı.'), (48, 'BM Karargah', 4, 'Marvel', 15, 'devam ediyor', 'Liderleri kandırıyor.'),
(49, 'Stark Lab 2', 4, 'Marvel', 13, 'devam ediyor', 'Zırhları yiyor.'), (50, 'Şehir Su', 4, 'Marvel', 15, 'devam ediyor', 'Suyu zehirledi.'),
(51, 'Kopru Halat', 4, 'Marvel', 13, 'devam ediyor', 'Halatı koparıyor.'), (52, 'Metro Tunel', 4, 'Marvel', 15, 'devam ediyor', 'Tuzak kurdu.'),
-- Marvel Tehdit Seviyesi 5
(53, 'Xandar', 5, 'Marvel', 17, 'devam ediyor', 'Thanos iniyor.'), (54, 'Wakanda', 5, 'Marvel', 19, 'devam ediyor', 'Kalkanı büküyor.'),
(55, 'Genosha 2', 5, 'Marvel', 17, 'devam ediyor', 'İşgal başladı.'), (56, 'Sokovia 2', 5, 'Marvel', 19, 'devam ediyor', 'Şehri kaldırıyor.'),
(57, 'Ay Ussu', 5, 'Marvel', 17, 'devam ediyor', 'Ussu yaktı.'), (58, 'Kuantum Kapı', 5, 'Marvel', 19, 'devam ediyor', 'Kapıyı bozdu.'),
(59, 'Evren Gecit', 5, 'Marvel', 17, 'devam ediyor', 'Portalı zorluyor.'), (60, 'Yorunge Laz.', 5, 'Marvel', 19, 'devam ediyor', 'Lazer ateşliyor.'),
-- DC Tehdit Seviyesi 1
(61, 'Gotham Bufe', 1, 'DC', 11, 'devam ediyor', 'Cüzdan çaldılar.'), (62, 'Metropolis P.', 1, 'DC', 12, 'devam ediyor', 'Bisiklet çaldılar.'),
(63, 'Star Sokak', 1, 'DC', 11, 'devam ediyor', 'Yazı yazıyorlar.'), (64, 'Central Gar', 1, 'DC', 12, 'devam ediyor', 'Bavul çalıyorlar.'),
(65, 'Blud. Iskele', 1, 'DC', 11, 'devam ediyor', 'Haraç kestiler.'), (66, 'Kutuphane', 1, 'DC', 12, 'devam ediyor', 'Kavga çıkardılar.'),
(67, 'Coast Pazar', 1, 'DC', 11, 'devam ediyor', 'Mal çalıyorlar.'), (68, 'Gotham Cık.', 1, 'DC', 12, 'devam ediyor', 'Bulusma var.'),
-- DC Tehdit Seviyesi 2
(69, 'Saat Kulesi', 2, 'DC', 13, 'devam ediyor', 'Sabotaj var.'), (70, 'Arkham Kapı', 2, 'DC', 14, 'devam ediyor', 'Kapı patlayacak.'),
(71, 'GCPD Oto', 2, 'DC', 13, 'devam ediyor', 'Aracları yaktı.'), (72, 'Kitaplık 2', 2, 'DC', 14, 'devam ediyor', 'Rehineler var.'),
(73, 'Star Lab Giriş', 2, 'DC', 13, 'devam ediyor', 'Kaçak uçuş.'), (74, 'DC Muze', 2, 'DC', 14, 'devam ediyor', 'Tabloyu aldı.'),
(75, 'Star Kopru', 2, 'DC', 13, 'devam ediyor', 'Tuzak bıraktı.'), (76, 'DC Rıhtım', 2, 'DC', 14, 'devam ediyor', 'Gemiye bomba koydu.'),
-- DC Tehdit Seviyesi 3
(77, 'Blackgate', 3, 'DC', 15, 'devam ediyor', 'İsyan cıktı.'), (78, 'Botanik B.', 3, 'DC', 16, 'devam ediyor', 'Nisancı pusuda.'),
(79, 'Belediye 2', 3, 'DC', 15, 'devam ediyor', 'Baskan rehin.'), (80, 'Stadyum DC', 3, 'DC', 16, 'devam ediyor', 'Ateş acacak.'),
(81, 'Wayne Arge 2', 3, 'DC', 15, 'devam ediyor', 'Silah caldı.'), (82, 'Lex Lojistik', 3, 'DC', 16, 'devam ediyor', 'Konvoyu durdurdu.'),
(83, 'Hastane DC', 3, 'DC', 15, 'devam ediyor', 'Kusatma var.'), (84, 'Su Depo DC', 3, 'DC', 16, 'devam ediyor', 'Sebekeyi bozdu.'),
-- DC Tehdit Seviyesi 4
(85, 'Wayne Kul. 2', 4, 'DC', 17, 'devam ediyor', 'Bina patlıyor.'), (86, 'Lex Sunucu', 4, 'DC', 18, 'devam ediyor', 'Agları kesti.'),
(87, 'Planet Ofis', 4, 'DC', 17, 'devam ediyor', 'Yazarlar rehin.'), (88, 'JL Gözlemevi', 4, 'DC', 18, 'devam ediyor', 'Uyduları aldı.'),
(89, 'DC Su Zehir', 4, 'DC', 17, 'devam ediyor', 'Suyu yaktı.'), (90, 'DC Santral', 4, 'DC', 18, 'devam ediyor', 'Yukleme yaptı.'),
(91, 'DC Lab 3', 4, 'DC', 17, 'devam ediyor', 'Zehir yaydı.'), (92, 'Arkham Hucre', 4, 'DC', 18, 'devam ediyor', 'Hucreler acık.'),
-- DC Tehdit Seviyesi 5
(93, 'Apokolips DC', 5, 'DC', 19, 'devam ediyor', 'Ordu iniyor.'), (94, 'Oa Batarya 2', 5, 'DC', 20, 'devam ediyor', 'Parcalıyor.'),
(95, 'Kripton 2', 5, 'DC', 19, 'devam ediyor', 'Teknoloji caldı.'), (96, 'Phantom Yırtık', 5, 'DC', 20, 'devam ediyor', 'Boyut yırtıldı.'),
(97, 'Themyscira 2', 5, 'DC', 19, 'devam ediyor', 'Adayı yakacak.'), (98, 'Dunya Yor. 2', 5, 'DC', 20, 'devam ediyor', 'Uydular dusuyor.'),
(99, 'Atlantis 2', 5, 'DC', 19, 'devam ediyor', 'Okyanus kurudu.'), (100, 'Anti Yasam', 5, 'DC', 20, 'devam ediyor', 'Enerji yayıyor.');

SELECT pg_catalog.setval('public.gorev_gorev_id_seq', 100, true);