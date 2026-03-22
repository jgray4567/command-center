async function load() {
  const res = await fetch('./data/status.json?ts=' + Date.now());
  const data = await res.json();

  document.getElementById('updated').textContent = `Updated ${data.updatedAt}`;

  const kpis = document.getElementById('kpis');
  kpis.innerHTML = '';
  for (const k of data.kpis) {
    const el = document.createElement('div');
    el.className = 'card';
    el.innerHTML = `<div class="label">${k.label}</div><div class="value">${k.value}</div>`;
    kpis.appendChild(el);
  }

  const focus = document.getElementById('focusList');
  focus.innerHTML = data.focus.map(x => `<li>${x}</li>`).join('');

  const projects = document.getElementById('projects');
  projects.innerHTML = data.projects.map(p => `
    <div class="project">
      <div class="name">${p.name} <span class="badge ${p.status==='On Track' ? 'ok':'warn'}">${p.status}</span></div>
      <div class="meta">Next: ${p.next} · Owner: ${p.owner}</div>
    </div>
  `).join('');

  const pipeline = document.getElementById('pipeline');
  pipeline.innerHTML = data.pipeline.map(x => `<li>${x}</li>`).join('');
}

document.getElementById('refreshBtn').addEventListener('click', load);
load();
