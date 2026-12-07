const router = require('express').Ro  
const router = require('express').Router();
const { sql, getPool, wrap } = require('../db');

const fromView = (viewName, orderBy) => wrap(async (req, res) => {
  const pool = await getPool();
  const r = await pool.request().query('SELECT * FROM dbo.' + viewName + (orderBy ? ' ORDER BY ' + orderBy : ''));
  res.json(r.recordset);
});

router.get('/client-summary',     fromView('vw_ClientProjectSummary', 'ClientID'));
router.get('/project-payments',   fromView('vw_ProjectPaymentSummary', 'AssignmentID'));
router.get('/service-revenue',    fromView('vw_ServiceRevenueReport', 'TotalPaid DESC'));
router.get('/freelancer-projects',fromView('vw_FreelancerProjectSummary', 'FreelancerID'));


router.get('/skills', wrap(async (req, res) => {
  const pool = await getPool();
  const r = await pool.request().query('SELECT SkillID, SkillName FROM AISkill ORDER BY SkillName');
  res.json(r.recordset);
}));


router.get('/revenue', wrap(async (req, res) => {
  const pool = await getPool();
  const r = await pool.request()
    .input('FromDate', sql.Date, new Date(req.query.from))
    .input('ToDate', sql.Date, new Date(req.query.to))
    .execute('dbo.sp_PaymentRevenueReport');
  res.json(r.recordset);
}));

router.get('/freelancers-by-skill', wrap(async (req, res) => {
  const pool = await getPool();
  const r = await pool.request()
    .input('SkillID', sql.Int, req.query.skillId)
    .input('MinYears', sql.Int, req.query.minYears || 0)
    .execute('dbo.sp_GetFreelancersBySkill');
  res.json(r.recordset);
}));

module.exports = router;
const { sql, getPool, wrap } = require('../db');


const fromView = (viewName, orderBy) => wrap(async (req, res) => {
  const pool = await getPool();
  const r = await pool.request().query('SELECT * FROM dbo.' + viewName + (orderBy ? ' ORDER BY ' + orderBy : ''));
  res.json(r.recordset);
});

router.get('/client-summary',     fromView('vw_ClientProjectSummary', 'ClientID'));
router.get('/project-payments',   fromView('vw_ProjectPaymentSummary', 'AssignmentID'));
router.get('/service-revenue',    fromView('vw_ServiceRevenueReport', 'TotalPaid DESC'));
router.get('/freelancer-projects',fromView('vw_FreelancerProjectSummary', 'FreelancerID'));

router.get('/skills', wrap(async (req, res) => {
  const pool = await getPool();
  const r = await pool.request().query('SELECT SkillID, SkillName FROM AISkill ORDER BY SkillName');
  res.json(r.recordset);
}));

router.get('/revenue', wrap(async (req, res) => {
  const pool = await getPool();
  const r = await pool.request()
    .input('FromDate', sql.Date, new Date(req.query.from))
    .input('ToDate', sql.Date, new Date(req.query.to))
    .execute('dbo.sp_PaymentRevenueReport');
  res.json(r.recordset);
}));

router.get('/freelancers-by-skill', wrap(async (req, res) => {
  const pool = await getPool();
  const r = await pool.request()
    .input('SkillID', sql.Int, req.query.skillId)
    .input('MinYears', sql.Int, req.query.minYears || 0)
    .execute('dbo.sp_GetFreelancersBySkill');
  res.json(r.recordset);
}));

module.exports = router;
