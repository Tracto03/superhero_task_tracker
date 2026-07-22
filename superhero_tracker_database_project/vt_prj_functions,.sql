-- Güç Puanı Hesabı
CREATE OR REPLACE FUNCTION public.fn_guc_puani_artir() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE
    mevcut_guc INT; cap INT;
BEGIN
    IF NEW.gorev_hero_id IS NULL THEN RETURN NEW; END IF;

-- Başarı Durumu
    IF NEW.gorev_basari_durumu = 'başarılı' AND (OLD.gorev_basari_durumu IS DISTINCT FROM 'başarılı') THEN
        SELECT hero_guc_puani INTO mevcut_guc FROM Super_Kahraman WHERE hero_id = NEW.gorev_hero_id;
        CASE NEW.gorev_tehdit_seviyesi
            WHEN 1 THEN cap := 30; WHEN 2 THEN cap := 50; WHEN 3 THEN cap := 60; WHEN 4 THEN cap := 75; WHEN 5 THEN cap := 100; ELSE cap := 100; 
        END CASE;
        IF mevcut_guc < cap THEN
            UPDATE Super_Kahraman SET hero_guc_puani = LEAST(cap, hero_guc_puani + 10) WHERE hero_id = NEW.gorev_hero_id;
        END IF;
    END IF;

-- Başarısızlık Durumu
    IF NEW.gorev_basari_durumu = 'başarısız' AND (OLD.gorev_basari_durumu IS DISTINCT FROM 'başarısız') THEN
        UPDATE Super_Kahraman SET hero_guc_puani = GREATEST(0, hero_guc_puani - 5) WHERE hero_id = NEW.gorev_hero_id;
    END IF;
    RETURN NEW;
END; $$;

CREATE TRIGGER trg_guc_puani_artir AFTER UPDATE OF gorev_basari_durumu ON public.gorev FOR EACH ROW EXECUTE FUNCTION public.fn_guc_puani_artir();

-- Memnuniyet Hesabı
CREATE OR REPLACE FUNCTION public.fn_memnuniyet_guncelle() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
    IF NEW.gorev_basari_durumu = 'başarılı' AND NEW.gorev_basari_puani IS NOT NULL THEN
        UPDATE Super_Kahraman SET hero_memnuniyet_puani = (SELECT AVG(gorev_basari_puani) FROM Gorev WHERE gorev_hero_id = NEW.gorev_hero_id AND gorev_basari_durumu = 'başarılı') WHERE hero_id = NEW.gorev_hero_id;
    END IF;
    RETURN NEW;
END; $$;

CREATE TRIGGER trg_memnuniyet_guncelle AFTER UPDATE OF gorev_basari_durumu, gorev_basari_puani ON public.gorev FOR EACH ROW EXECUTE FUNCTION public.fn_memnuniyet_guncelle();

CREATE OR REPLACE FUNCTION public.fn_kahraman_gorev_raporu(p_hero_id integer)
RETURNS text
LANGUAGE plpgsql
AS $$
DECLARE
    gorev_cursor CURSOR FOR 
        SELECT gorev_konum, gorev_basari_durumu 
        FROM public.gorev 
        WHERE gorev_hero_id = p_hero_id;
    gorev_record RECORD;
    rapor TEXT := '';
BEGIN
    OPEN gorev_cursor;
    LOOP
        FETCH gorev_cursor INTO gorev_record;
        EXIT WHEN NOT FOUND;
        rapor := rapor || gorev_record.gorev_konum || ' (' || gorev_record.gorev_basari_durumu || '), ';
    END LOOP;
    CLOSE gorev_cursor;
    
    IF rapor = '' THEN
        RETURN 'Bu kahramana ait görev kaydı yok.';
    END IF;
    
    RETURN 'Görevler: ' || substring(rapor, 1, length(rapor)-2);
END;
$$;

CREATE OR REPLACE FUNCTION public.fn_evren_kriz_durumu(p_evren varchar)
RETURNS integer
LANGUAGE plpgsql
AS $$
DECLARE
    kriz_sayisi INT;
BEGIN
    SELECT COUNT(*) INTO kriz_sayisi 
    FROM public.gorev 
    WHERE gorev_evren = p_evren AND gorev_basari_durumu = 'devam ediyor' AND gorev_tehdit_seviyesi >= 4;
    
    RETURN kriz_sayisi;
END;
$$;

CREATE OR REPLACE FUNCTION public.fn_kahraman_rutbesi(p_guc integer)
RETURNS varchar
LANGUAGE plpgsql
AS $$
BEGIN
    IF p_guc >= 80 THEN RETURN 'Sınıf S (Efsane)';
    ELSIF p_guc >= 50 THEN RETURN 'Sınıf A (Uzman)';
    ELSE RETURN 'Sınıf B (Çaylak)';
    END IF;
END;
$$;