

const pages = [
  ['index.html', 'Home'],
  ['freelancers.html', 'Freelancers'],
  ['projects.html', 'Projects'],
  ['proposals.html', 'Proposals'],
  ['payments.html', 'Payments and Reviews'],
  ['reports.html', 'Reports']
];


document.addEventListener('DOMContentLoaded', () => {
  const nav = document.getElementById('nav');
  const current = location.pathname.split('/').pop() || 'index.html';
  if (nav) nav.innerHTML = pages.map(p =>
    '<a href="' + p[0] + '"' + (p[0] === current ? ' class="active"' : '') + '>' + p[1] + '</a>'
  ).join('');
});

async function api(url, method = 'GET', body) {
  const options = { method, headers: { 'Content-Type': 'application/json' } };
  if (body) options.body = JSON.stringify(body);
  const res = await fetch(url, options);
  const data = await res.json().catch(() => ({}));
  if (!res.ok) throw new Error(data.error || 'Request failed');
  return data;
}

function esc(value) {
  return String(value === null || value === undefined ? '' : value).replace(/[&<>"']/g, c => (
    { '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]
  ));
}

function fmt(value) {
  if (typeof value === 'string' && /^\d{4}-\d{2}-\d{2}T00:00:00\.000Z$/.test(value)) return value.slice(0, 10);
  return value;
}


const statusColours = {
  Active: 'ok', Completed: 'ok', Paid: 'ok', Accepted: 'ok',
  Suspended: 'bad', Closed: 'bad', Cancelled: 'bad', Rejected: 'bad', Failed: 'bad'
};

 
function cell(col, value) {
  const text = esc(fmt(value));
  if (value && /Status$/.test(col)) return '<td><span class="badge ' + (statusColours[value] || 'info') + '">' + text + '</span></td>';
  if (value && /Level$/.test(col)) return '<td><span class="badge level">' + text + '</span></td>';
  if (typeof value === 'number') return '<td class="num">' + text + '</td>';
  return '<td>' + text + '</td>';
}

function renderTable(id, rows) {
  const el = document.getElementById(id);
  if (!rows || !rows.length) { el.innerHTML = '<p>No records.</p>'; return; }
  const cols = Object.keys(rows[0]);
  el.innerHTML = '<div class="table-wrap"><table><tr>' +
    cols.map(c => '<th' + (typeof rows[0][c] === 'number' ? ' class="num"' : '') + '>' + esc(c) + '</th>').join('') + '</tr>' +
    rows.map(r => '<tr>' + cols.map(c => cell(c, r[c])).join('') + '</tr>').join('') +
    '</table></div>';
}

function showMsg(text, isError) {
  const m = document.getElementById('msg');
  if (m) { m.textContent = text; m.className = 'msg ' + (isError ? 'error' : 'ok'); }
}

async function loadSelect(id, url, valueKey, labelKey, blankLabel) {
  const rows = await api(url);
  const blank = blankLabel ? '<option value="">' + esc(blankLabel) + '</option>' : '';
  document.getElementById(id).innerHTML = blank +
    rows.map(r => '<option value="' + esc(r[valueKey]) + '">' + esc(r[labelKey]) + '</option>').join('');
  return rows;
}

const val = id => document.getElementById(id).value.trim();
