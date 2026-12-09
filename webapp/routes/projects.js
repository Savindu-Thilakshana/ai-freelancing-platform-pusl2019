
const router = require('express').Router();

const { sql, getPool, wrap } = require('../db');

//  client's projects and service names
router.get('/', wrap(async (req, res) => {

  const pool = await getPool();
  const r = await pool.request().query(`
    SELECT p.ProjectID, p.Title, c.ClientName, ISNULL(s.ServiceName, '-') AS Service,
           p.Budget, p.Deadline, p.ProjectStatus
    
           FROM Project p
    JOIN Client c ON c.ClientID = p.ClientID
    LEFT JOIN AIService s ON s.ServiceID = p.ServiceID
    ORDER BY p.ProjectID DESC`);
  
    res.json(r.recordset);
}));

// table and drop-down
router.get('/clients', wrap(async (req, res) => {
  const pool = await getPool();
  const r = await pool.request().query(`
    SELECT ClientID, ClientName, ContactPerson, ClientType, Country, AccountStatus
    FROM Client ORDER BY ClientID`);
  res.json(r.recordset);
}));

// Services and skills for drop-downs
router.get('/services', wrap(async (req, res) => {
  const pool = await getPool();
  const r = await pool.request().query('SELECT ServiceID, ServiceName FROM AIService ORDER BY ServiceName');
  res.json(r.recordset);
}));

router.get('/skills', wrap(async (req, res) => {
  const pool = await getPool();
  const r = await pool.request().query('SELECT SkillID, SkillName FROM AISkill ORDER BY SkillName');
  res.json(r.recordset);
}));

// Skills required by each project
router.get('/requirements', wrap(async (req, res) => {
  const pool = await getPool();
  const r = await pool.request().query(`
    SELECT pr.ProjectID, p.Title AS Project, s.SkillName, pr.MinExperienceYears,
           CASE pr.IsMandatory WHEN 1 THEN 'Yes' ELSE 'No' END AS Mandatory
    FROM ProjectRequirement pr
    JOIN Project p ON p.ProjectID = pr.ProjectID
    JOIN AISkill s ON s.SkillID = pr.SkillID
    ORDER BY pr.ProjectID, s.SkillName`);
  res.json(r.recordset);
}));

//post new project using the stored procedure sp_RegisterProject

router.post('/', wrap(async (req, res) => {
  const b = req.body;
  const pool = await getPool();
  const r = await pool.request()
    .input('ClientID', sql.Int, b.clientId)
    .input('ServiceID', sql.Int, b.serviceId || null)
    .input('Title', sql.NVarChar(150), b.title)
    .input('Description', sql.NVarChar(2000), b.description || null)
    .input('Budget', sql.Decimal(12, 2), b.budget)
    .input('Deadline', sql.Date, new Date(b.deadline))
    .output('NewProjectID', sql.Int)
    .execute('dbo.sp_RegisterProject');
  res.json({ projectId: r.output.NewProjectID });
}));

// Adding required skill to a project
router.post('/:id/requirements', wrap(async (req, res) => {
  const b = req.body;
  const pool = await getPool();
  await pool.request()
    .input('ProjectID', sql.Int, req.params.id)
    .input('SkillID', sql.Int, b.skillId)
    .input('MinYears', sql.Int, b.minYears)
    .input('IsMandatory', sql.Bit, b.mandatory ? 1 : 0)
    .query(`INSERT INTO ProjectRequirement (ProjectID, SkillID, MinExperienceYears, IsMandatory)
            VALUES (@ProjectID, @SkillID, @MinYears, @IsMandatory)`);
  res.json({ ok: true });
}));

module.exports = router;
