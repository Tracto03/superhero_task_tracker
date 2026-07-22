-- Kötü Adamlar
CREATE TABLE public.kotu_adam (
    kotu_adam_id SERIAL PRIMARY KEY,
    kotu_adam_ad character varying(100),
    kotu_adam_tehdit_seviyesi integer,
    kotu_adam_koken character varying(100) CHECK (kotu_adam_koken IN ('Marvel', 'DC'))
);

-- Kritikler
CREATE TABLE public.kritikler (
    kritik_id SERIAL PRIMARY KEY,
    kritik_ad character varying(100),
    kritik_eski_kahraman_ismi character varying(100) UNIQUE,
    uzmanlik_alani character varying(255),
    kritik_koken character varying(10) CHECK (kritik_koken IN ('Marvel', 'DC')),
    e_posta character varying(100) UNIQUE,
    sifre character varying(100)
);

-- Kahramanlar
CREATE TABLE public.super_kahraman (
    hero_id SERIAL PRIMARY KEY,
    hero_ad character varying(100) UNIQUE,
    hero_yas integer,
    hero_konum character varying(100),
    hero_super_guc character varying(255),
    hero_memnuniyet_puani numeric(5,2) DEFAULT 3.00,
    hero_guc_puani integer DEFAULT 0,
    hero_koken character varying(10) CHECK (hero_koken IN ('Marvel', 'DC')),
    hero_e_posta character varying(100) UNIQUE,
    hero_sifre character varying(100)
);

-- Görevler
CREATE TABLE public.gorev (
    gorev_id SERIAL PRIMARY KEY,
    gorev_konum character varying(100),
    gorev_tehdit_seviyesi integer,
    gorev_onerilen_yetenekler character varying(255),
    gorev_tehlikedeki_kisiler character varying(255),
    gorev_evren character varying(10) CHECK (gorev_evren IN ('Marvel', 'DC')),
    gorev_kotu_adam_id integer REFERENCES public.kotu_adam(kotu_adam_id) ON DELETE CASCADE,
    gorev_basari_durumu character varying(20) DEFAULT 'devam ediyor' CHECK (gorev_basari_durumu IN ('devam ediyor', 'onay bekliyor', 'başarısız', 'başarılı')),
    gorev_hero_id integer REFERENCES public.super_kahraman(hero_id) ON DELETE CASCADE,
    gorev_kritik_id integer REFERENCES public.kritikler(kritik_id),
    gorev_basari_puani integer CHECK (gorev_basari_puani <= 5),
    gorev_aciklama TEXT
);

-- View
CREATE VIEW public.vw_gorev_detaylari AS
SELECT g.gorev_id, g.gorev_konum, g.gorev_tehdit_seviyesi, g.gorev_basari_durumu, g.gorev_basari_puani, g.gorev_aciklama, g.gorev_hero_id, g.gorev_kritik_id, h.hero_ad, k.kotu_adam_ad, kr.kritik_ad
FROM (((public.gorev g
LEFT JOIN public.super_kahraman h ON ((g.gorev_hero_id = h.hero_id)))
LEFT JOIN public.kotu_adam k ON ((g.gorev_kotu_adam_id = k.kotu_adam_id)))
LEFT JOIN public.kritikler kr ON ((g.gorev_kritik_id = kr.kritik_id)));

CREATE VIEW public.vw_gorev_detaylari AS
SELECT g.gorev_id, g.gorev_konum, g.gorev_tehdit_seviyesi, g.gorev_evren, g.gorev_basari_durumu, g.gorev_basari_puani, g.gorev_aciklama, g.gorev_hero_id, g.gorev_kritik_id, h.hero_ad, k.kotu_adam_ad, kr.kritik_ad
FROM public.gorev g
LEFT JOIN public.super_kahraman h ON g.gorev_hero_id = h.hero_id
LEFT JOIN public.kotu_adam k ON g.gorev_kotu_adam_id = k.kotu_adam_id
LEFT JOIN public.kritikler kr ON g.gorev_kritik_id = kr.kritik_id;