// Owner: Member 5 - Payment, Review
const router = require('express').Router();
const { sql, getPool, wrap } = require('../db');

// All payments
router.get('/', wrap(async (req, res) => {
  const pool = await getPool();
  const r = await pool.request().query(`
    SELECT pay.PaymentID, pay.AssignmentID, pr.Title AS Project,
           f.FirstName + ' ' + f.LastName AS Freelancer,
           pay.Amount, pay.PaymentDate, pay.PaymentMethod, pay.PaymentStatus, pay.TransactionRef
    FROM Payment pay
    JOIN Assignment a ON a.AssignmentID = pay.AssignmentID
    JOIN Proposal pp  ON pp.ProposalID = a.ProposalID
    JOIN Project pr   ON pr.ProjectID = pp.ProjectID
    JOIN Freelancer f ON f.FreelancerID = pp.FreelancerID
    ORDER BY pay.PaymentID DESC`);
  res.json(r.recordset);
}));

// Assignments for the payment drop-down (shows what is still unpaid)
router.get('/assignments', wrap(async (req, res) => {
  const pool = await getPool();
  const r = await pool.request().query(`
    SELECT a.AssignmentID,
           CONCAT('#', a.AssignmentID, ' - ', pr.Title, ' (outstanding ',
                  dbo.fn_GetOutstandingAmount(a.AssignmentID), ')') AS Label
    FROM Assignment a
    JOIN Proposal pp ON pp.ProposalID = a.ProposalID
    JOIN Project pr  ON pr.ProjectID = pp.ProjectID
    ORDER BY a.AssignmentID`);
  res.json(r.recordset);
}));

// Completed assignments for the review drop-down
router.get('/completed-assignments', wrap(async (req, res) => {
  const pool = await getPool();
  const r = await pool.request().query(`
    SELECT a.AssignmentID, CONCAT('#', a.AssignmentID, ' - ', pr.Title) AS Label
    FROM Assignment a
    JOIN Proposal pp ON pp.ProposalID = a.ProposalID
    JOIN Project pr  ON pr.ProjectID = pp.ProjectID
    WHERE a.AssignmentStatus = 'Completed'
    ORDER BY a.AssignmentID`);
  res.json(r.recordset);
}));

// Record a payment with sp_RecordPayment (the trigger blocks overpayment)
router.post('/', wrap(async (req, res) => {
  const b = req.body;
  const pool = await getPool();
  const r = await pool.request()
    .input('AssignmentID', sql.Int, b.assignmentId)
    .input('Amount', sql.Decimal(12, 2), b.amount)
    .input('PaymentMethod', sql.NVarChar(30), b.method)
    .input('TransactionRef', sql.NVarChar(60), b.transactionRef || null)
    .execute('dbo.sp_RecordPayment');
  res.json(r.recordset[0]);
}));

// All reviews
router.get('/reviews', wrap(async (req, res) => {
  const pool = await getPool();
  const r = await pool.request().query(`
    SELECT rv.ReviewID, rv.AssignmentID, pr.Title AS Project, rv.ReviewerType,
           rv.Rating, rv.Comment, rv.ReviewDate
    FROM Review rv
    JOIN Assignment a ON a.AssignmentID = rv.AssignmentID
    JOIN Proposal pp  ON pp.ProposalID = a.ProposalID
    JOIN Project pr   ON pr.ProjectID = pp.ProjectID
    ORDER BY rv.ReviewID DESC`);
  res.json(r.recordset);
}));

// Add a review with sp_AddReview (only completed assignments)
router.post('/reviews', wrap(async (req, res) => {
  const b = req.body;
  const pool = await getPool();
  const r = await pool.request()
    .input('AssignmentID', sql.Int, b.assignmentId)
    .input('ReviewerType', sql.NVarChar(20), b.reviewerType)
    .input('Rating', sql.Int, b.rating)
    .input('Comment', sql.NVarChar(1000), b.comment || null)
    .execute('dbo.sp_AddReview');
  res.json(r.recordset[0]);
}));

module.exports = router;
