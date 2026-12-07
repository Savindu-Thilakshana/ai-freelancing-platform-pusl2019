

require('dotenv').config();
const express = require('express');
const fs = require('fs');
const path = require('path');

const app = express();
app.use(express.json());
app.use(express.static(path.join(__dirname, 'public')));



['freelancers', 'projects', 'proposals', 'payments', 'reports'].forEach(name => {
  const file = path.join(__dirname, 'routes', name + '.js');
  if (fs.existsSync(file)) app.use('/api/' + name, require(file));
});


app.use((err, req, res, next) => {
  console.error(err.message);
  const status = err.number || err.originalError ? 400 : 500;
  res.status(status).json({ error: err.message });
});

const port = process.env.PORT || 3000;
app.listen(port, () => console.log('Server running at http://localhost:' + port));
