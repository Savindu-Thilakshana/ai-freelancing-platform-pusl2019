const router = require('express').Router();
const { sql, getPool, wrap } = require('../db');

router.get('/', wrap(async (req, res) => {
  const pool = await getPool();
  const r = await pool.request().query(`
    SELECT FreelancerID, FirstName + ' ' + LastName AS Name, Country, HourlyRate,
           ExperienceYears, AccountStatus,
           dbo.fn_GetFreelancerRating(FreelancerID) AS AvgRating
    FROM Freelancer ORDER BY FreelancerID`);
  res.json(r.recordset);
}));

router.get('/skills', wrap(async (req, res) => {
  const pool = await getPool();
  const r = await pool.request().query(`
    SELECT s.SkillID, s.SkillName, c.CategoryName
    FROM AISkill s JOIN SkillCategory c ON c.CategoryID = s.CategoryID
    ORDER BY s.SkillName`);
  res.json(r.recordset);
}));

router.get('/services', wrap(async (req, res) => {
  const pool = await getPool();
  const r = await pool.request().query(`
    SELECT sv.ServiceID, sv.ServiceName, c.CategoryName, sv.BaseRate
    FROM AIService sv JOIN SkillCategory c ON c.CategoryID = sv.CategoryID
    ORDER BY sv.ServiceID`);
  res.json(r.recordset);
}));

router.get('/skill-links', wrap(async (req, res) => {
  const pool = await getPool();
  const r = await pool.request().query(`
    SELECT f.FirstName + ' ' + f.LastName AS Freelancer, s.SkillName,
           fs.ProficiencyLevel, fs.YearsExperience
    FROM FreelancerSkill fs
    JOIN Freelancer f ON f.FreelancerID = fs.FreelancerID
    JOIN AISkill s    ON s.SkillID = fs.SkillID
    ORDER BY f.FreelancerID, s.SkillName`);
  res.json(r.recordset);
}));

router.post('/', wrap(async (req, res) => {
  const b = req.body;
  const pool = await getPool();
  const r = await pool.request()
    .input('FirstName', sql.NVarChar(50), b.firstName)
    .input('LastName', sql.NVarChar(50), b.lastName)
    .input('Email', sql.NVarChar(150), b.email)
    .input('Phone', sql.NVarChar(20), b.phone || null)
    .input('Country', sql.NVarChar(60), b.country)
    .input('Bio', sql.NVarChar(1000), b.bio || null)
    .input('HourlyRate', sql.Decimal(8, 2), b.hourlyRate)
    .input('ExperienceYears', sql.Int, b.experienceYears)
    .query(`INSERT INTO Freelancer (FirstName, LastName, Email, Phone, Country, Bio, HourlyRate, ExperienceYears)
            OUTPUT INSERTED.FreelancerID
            VALUES (@FirstName, @LastName, @Email, @Phone, @Country, @Bio, @HourlyRate, @ExperienceYears)`);
  res.json({ freelancerId: r.recordset[0].FreelancerID });
}));

router.post('/:id/skills', wrap(async (req, res) => {
  const b = req.body;
  const pool = await getPool();
  await pool.request()
    .input('FreelancerID', sql.Int, req.params.id)
    .input('SkillID', sql.Int, b.skillId)
    .input('Level', sql.NVarChar(20), b.level)
    .input('Years', sql.Int, b.years)
    .query(`INSERT INTO FreelancerSkill (FreelancerID, SkillID, ProficiencyLevel, YearsExperience)
            VALUES (@FreelancerID, @SkillID, @Level, @Years)`);
  res.json({ ok: true });
}));

module.exports = router;
