const router = require('express').Router();
const { sql, getPool, wrap } = require('../db');


router.get('/', wrap(async (req, res) => {
  const pool = await getPool();
  const r = await pool.request().query(`
    SELECT pp.ProposalID, pr.Title AS Project, f.FirstName + ' ' + f.LastName AS Freelancer,
           pp.ProposedAmount, pp.EstimatedDays, pp.ProposalStatus,
           CONVERT(VARCHAR(16), pp.SubmittedDate, 120) AS Submitted
    FROM Proposal pp
    JOIN Project pr   ON pr.ProjectID = pp.ProjectID
    JOIN Freelancer f ON f.FreelancerID = pp.FreelancerID
    ORDER BY pp.ProposalID DESC`);
  res.json(r.recordset);
}));


router.get('/open-projects', wrap(async (req, res) => {
  const pool = await getPool();
  const r = await pool.request().query(`SELECT ProjectID, Title FROM Project WHERE ProjectStatus = 'Open' ORDER BY Title`);
  res.json(r.recordset);
}));

router.get('/freelancers', wrap(async (req, res) => {
  const pool = await getPool();
  const r = await pool.request().query(`
    SELECT FreelancerID, FirstName + ' ' + LastName AS Name
    FROM Freelancer WHERE AccountStatus = 'Active' ORDER BY FirstName`);
  res.json(r.recordset);
}));


router.post('/', wrap(async (req, res) => {
  const b = req.body;
  const pool = await getPool();

  const check = await pool.request()
    .input('ProjectID', sql.Int, b.projectId)
    .query('SELECT ProjectStatus FROM Project WHERE ProjectID = @ProjectID');
  if (!check.recordset.length || check.recordset[0].ProjectStatus !== 'Open') {
    return res.status(400).json({ error: 'This project is not open for proposals.' });
  }

  await pool.request()
    .input('ProjectID', sql.Int, b.projectId)
    .input('FreelancerID', sql.Int, b.freelancerId)
    .input('Amount', sql.Decimal(12, 2), b.amount)
    .input('Days', sql.Int, b.days)
    .input('Cover', sql.NVarChar(2000), b.coverLetter || null)
    .query(`INSERT INTO Proposal (ProjectID, FreelancerID, ProposedAmount, EstimatedDays, CoverLetter)
            VALUES (@ProjectID, @FreelancerID, @Amount, @Days, @Cover)`);
  res.json({ ok: true });
}));


router.post('/:id/accept', wrap(async (req, res) => {
  const pool = await getPool();
  const r = await pool.request()
    .input('ProposalID', sql.Int, req.params.id)
    .execute('dbo.sp_AcceptProposal');
  res.json({ assignmentId: r.recordset[0].NewAssignmentID });
}));


router.get('/assignments', wrap(async (req, res) => {
  const pool = await getPool();
  const r = await pool.request().query(`
    SELECT a.AssignmentID, pr.Title AS Project, f.FirstName + ' ' + f.LastName AS Freelancer,
           a.StartDate, a.EndDate, a.AgreedAmount, a.AssignmentStatus
    FROM Assignment a
    JOIN Proposal pp  ON pp.ProposalID = a.ProposalID
    JOIN Project pr   ON pr.ProjectID = pp.ProjectID
    JOIN Freelancer f ON f.FreelancerID = pp.FreelancerID
    ORDER BY a.AssignmentID DESC`);
  res.json(r.recordset);
}));


router.post('/assignments/:id/complete', wrap(async (req, res) => {
  const pool = await getPool();
  await pool.request()
    .input('AssignmentID', sql.Int, req.params.id)
    .query(`UPDATE Assignment SET AssignmentStatus = 'Completed',
                   EndDate = CAST(GETDATE() AS DATE)
            WHERE AssignmentID = @AssignmentID AND AssignmentStatus = 'Active'
              AND StartDate <= CAST(GETDATE() AS DATE)`);
  res.json({ ok: true });
}));

module.exports = router;
