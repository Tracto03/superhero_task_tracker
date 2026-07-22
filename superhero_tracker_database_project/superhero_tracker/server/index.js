const express = require('express');
const cors = require('cors');
const path = require('path');
const pool = require('./db');

const app = express();
app.use(cors());
app.use(express.json());
app.use(express.static(path.join(__dirname, '../public')));

app.post('/api/login', async (req, res) => {
    const { email, password, role } = req.body;
    try {
        let table = role === 'hero' ? 'super_kahraman' : 'kritikler';
        let emailCol = role === 'hero' ? 'hero_e_posta' : 'e_posta';
        let passCol = role === 'hero' ? 'hero_sifre' : 'sifre';

        const result = await pool.query(`SELECT * FROM ${table} WHERE ${emailCol} = $1 AND ${passCol} = $2`, [email, password]);
        if (result.rows.length > 0) res.json({ success: true, user: result.rows[0] });
        else res.status(401).json({ success: false, message: "Hatalı giriş" });
    } catch (err) { res.status(500).json({ error: err.message }); }
});

app.post('/api/register', async (req, res) => {
    const { role, email, password, name, age, location, power, origin, oldName, expertise } = req.body;
    try {
        if (role === 'hero') {
            await pool.query(
                `INSERT INTO super_kahraman (hero_ad, hero_yas, hero_konum, hero_super_guc, hero_koken, hero_e_posta, hero_sifre, hero_memnuniyet_puani, hero_guc_puani) 
                 VALUES ($1, $2, $3, $4, $5, $6, $7, 3.00, 0)`,
                [name, age || 20, location || 'Dünya', power || 'Bilinmiyor', origin || 'Marvel', email, password]
            );
        } else {
            await pool.query(
                `INSERT INTO kritikler (kritik_ad, kritik_eski_kahraman_ismi, uzmanlik_alani, kritik_koken, e_posta, sifre) 
                 VALUES ($1, $2, $3, $4, $5, $6)`,
                [name, oldName || 'Yok', expertise || 'Genel', origin || 'Marvel', email, password]
            );
        }
        res.json({ success: true });
    } catch (err) { res.status(500).json({ error: err.message }); }
});

app.delete('/api/user/:role/:id', async (req, res) => {
    const { role, id } = req.params;
    try {
        let table = role === 'hero' ? 'super_kahraman' : 'kritikler';
        let idCol = role === 'hero' ? 'hero_id' : 'kritik_id';
        await pool.query(`DELETE FROM ${table} WHERE ${idCol} = $1`, [id]);
        res.json({ success: true });
    } catch (err) { res.status(500).json({ error: err.message }); }
});

app.get('/api/me/:role/:id', async (req, res) => {
    const { role, id } = req.params;
    try {
        let table = role === 'hero' ? 'super_kahraman' : 'kritikler';
        let idCol = role === 'hero' ? 'hero_id' : 'kritik_id';
        const result = await pool.query(`SELECT * FROM ${table} WHERE ${idCol} = $1`, [id]);
        res.json(result.rows[0]);
    } catch (err) { res.status(500).json({ error: err.message }); }
});

app.get('/api/missions', async (req, res) => {
    try {
        const result = await pool.query('SELECT * FROM vw_gorev_detaylari ORDER BY gorev_id DESC');
        res.json(result.rows);
    } catch (err) { 
        res.status(500).json({ error: err.message }); 
    }
});

app.post('/api/missions/:id/take', async (req, res) => {
    const { hero_id } = req.body; 
    try {
        const missionRes = await pool.query('SELECT gorev_tehdit_seviyesi FROM gorev WHERE gorev_id = $1', [req.params.id]);
        const threat = missionRes.rows[0].gorev_tehdit_seviyesi;
        const heroRes = await pool.query('SELECT hero_guc_puani FROM super_kahraman WHERE hero_id = $1', [hero_id]);
        const power = heroRes.rows[0].hero_guc_puani;

        let minPower = 0;
        if(threat === 2) minPower = 30; if(threat === 3) minPower = 50; if(threat === 4) minPower = 60; if(threat === 5) minPower = 75;
        if (power < minPower) return res.status(403).json({ error: `Gücünüz yetersiz.` });

        await pool.query(`UPDATE gorev SET gorev_hero_id = $1, gorev_basari_durumu = 'onay bekliyor' WHERE gorev_id = $2`, [hero_id, req.params.id]);
        res.sendStatus(200);
    } catch (err) { res.status(500).json({ error: err.message }); }
});

app.post('/api/missions/:id/rate', async (req, res) => {
    const { kritik_id, durum, puan } = req.body;
    try {
        let finalPuan = durum === 'başarılı' ? puan : null;
        await pool.query(
            `UPDATE gorev SET gorev_kritik_id = $1, gorev_basari_durumu = $2, gorev_basari_puani = $3 WHERE gorev_id = $4`, 
            [kritik_id, durum, finalPuan, req.params.id]
        );
        res.sendStatus(200);
    } catch (err) { res.status(500).json({ error: err.message }); }
});

app.get('/api/heroes', async (req, res) => {
    try {
        const result = await pool.query('SELECT * FROM super_kahraman');
        res.json(result.rows);
    } catch (err) { res.status(500).json({ error: err.message }); }
});

app.get('/api/villains', async (req, res) => {
    try {
        const result = await pool.query('SELECT * FROM kotu_adam ORDER BY kotu_adam_tehdit_seviyesi DESC');
        res.json(result.rows);
    } catch (err) { res.status(500).json({ error: err.message }); }
});

app.listen(3000, () => console.log("Sunucu 3000 portunda aktif!"));