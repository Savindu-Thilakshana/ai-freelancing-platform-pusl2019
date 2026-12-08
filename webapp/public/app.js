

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
  if (nav) nav.innerHTML = pages.map(p => '<a href="' + p[0] + '">' + p[1] + '</a>').join('');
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


function renderTable(id, rows) {
  const el = document.getElementById(id);
  if (!rows || !rows.length) { el.innerHTML = '<p>No records.</p>'; return; }
  const cols = Object.keys(rows[0]);
  el.innerHTML = '<div class="table-wrap"><table><tr>' +
    cols.map(c => '<th>' + esc(c) + '</th>').join('') + '</tr>' +
    rows.map(r => '<tr>' + cols.map(c => '<td>' + esc(fmt(r[c])) + '</td>').join('') + '</tr>').join('') +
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
