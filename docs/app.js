(function () {
  'use strict';

  const themeBtn = document.getElementById('theme-toggle');
  const savedTheme = localStorage.getItem('jyotish-panchang-theme') || 'dark';
  document.documentElement.setAttribute('data-theme', savedTheme);

  if (themeBtn) {
    themeBtn.addEventListener('click', () => {
      const current = document.documentElement.getAttribute('data-theme') || 'dark';
      const next = current === 'dark' ? 'light' : 'dark';
      document.documentElement.setAttribute('data-theme', next);
      localStorage.setItem('jyotish-panchang-theme', next);
    });
  }

  let citiesList = [];
  const cityCache = {};
  let panchangData = null;
  let currentIndex = 0;
  let activeTab = 'choghadiya';

  const citySearch = document.getElementById('city-search');
  const citySelect = document.getElementById('city-select');
  const datePicker = document.getElementById('date-picker');
  const prevBtn = document.getElementById('prev-day');
  const nextBtn = document.getElementById('next-day');
  const todayBtn = document.getElementById('today-btn');

  function getTodayIstIso() {
    const now = new Date();
    const istMs = now.getTime() + 5.5 * 3600 * 1000;
    return new Date(istMs).toISOString().slice(0, 10);
  }

  function formatReadableDate(iso) {
    const [y, m, d] = iso.split('-').map(Number);
    const dt = new Date(Date.UTC(y, m - 1, d));
    return dt.toLocaleDateString('en-IN', {
      weekday: 'long',
      year: 'numeric',
      month: 'long',
      day: 'numeric',
      timeZone: 'UTC',
    });
  }

  function kvRow(k, v) {
    return `<div class="kv-row"><span class="kv-key">${k}</span><span class="kv-val">${v}</span></div>`;
  }

  function renderDay(idx) {
    if (!panchangData || !panchangData.days.length) return;
    currentIndex = Math.max(0, Math.min(idx, panchangData.days.length - 1));
    const day = panchangData.days[currentIndex];

    if (datePicker) {
      datePicker.value = day.date;
      datePicker.min = panchangData.days[0].date;
      datePicker.max = panchangData.days[panchangData.days.length - 1].date;
    }

    document.getElementById('selected-date-heading').textContent = formatReadableDate(day.date);
    document.getElementById('samvatsara-meta').textContent =
      `Samvatsara: ${day.samvatsara} (Next: ${day.samvatsaraTransition}) • Vara: ${day.vara.name} (${day.vara.lord})`;

    const loc = panchangData.location;
    document.getElementById('sun-strip').innerHTML = `
      <div class="metric-card"><div class="metric-label">Sunrise</div><div class="metric-value">${day.sunMoon.sunrise}</div><div class="metric-sub">${loc.name}</div></div>
      <div class="metric-card"><div class="metric-label">Sunset</div><div class="metric-value">${day.sunMoon.sunset}</div><div class="metric-sub">Hindu Sunset</div></div>
      <div class="metric-card"><div class="metric-label">Moonrise</div><div class="metric-value">${day.sunMoon.moonrise}</div><div class="metric-sub">Chandra Udaya</div></div>
      <div class="metric-card"><div class="metric-label">Moonset</div><div class="metric-value">${day.sunMoon.moonset}</div><div class="metric-sub">Chandra Asta</div></div>
      <div class="metric-card"><div class="metric-label">Vara &amp; Lord</div><div class="metric-value">${day.vara.name}</div><div class="metric-sub">${day.vara.lord}</div></div>
    `;

    const tithiRows = day.tithi.transitions.map((t) => kvRow(t.name, `${t.start} → ${t.end}`)).join('');
    const nakRows = day.nakshatra.transitions.map((n) => kvRow(`${n.name} (${n.lord})`, `${n.start} → ${n.end}`)).join('');
    const yogaRows = day.yoga.transitions.map((y) => kvRow(y.name, `${y.start} → ${y.end}`)).join('');
    const karanaRows = day.karana.transitions.map((k) => kvRow(k.name, `${k.start} → ${k.end}`)).join('');

    document.getElementById('core-grid').innerHTML = `
      <div class="card">
        <div class="card-title"><span>Tithi</span><span class="badge badge-gold">${day.tithi.paksha} • ${day.tithi.name}</span></div>
        <div class="kv-list">${tithiRows}</div>
      </div>
      <div class="card">
        <div class="card-title"><span>Nakshatra</span><span class="badge badge-gold">${day.nakshatra.name} (Pada ${day.nakshatra.pada})</span></div>
        <div class="kv-list">${nakRows}</div>
      </div>
      <div class="card">
        <div class="card-title"><span>Yoga</span><span class="badge badge-gold">${day.yoga.name}</span></div>
        <div class="kv-list">${yogaRows}</div>
      </div>
      <div class="card">
        <div class="card-title"><span>Karana</span><span class="badge badge-gold">${day.karana.name}</span></div>
        <div class="kv-list">${karanaRows}</div>
      </div>
    `;

    const a = day.auspicious;
    const inausp = day.inauspicious;
    const durm = inausp.durMuhurtam.length ? inausp.durMuhurtam.join(' &bull; ') : 'None';

    document.getElementById('muhurta-grid').innerHTML = `
      <div class="card">
        <div class="card-title"><span>Auspicious Muhurtas</span><span class="badge badge-good">Shubha</span></div>
        <div class="kv-list">
          ${kvRow('Brahma Muhurta', a.brahmaMuhurta)}
          ${kvRow('Pratah Sandhya', a.pratahSandhya)}
          ${kvRow('Abhijit Muhurta', a.abhijitMuhurta)}
          ${kvRow('Vijaya Muhurta', a.vijayaMuhurta)}
          ${kvRow('Godhuli Muhurta', a.godhuliMuhurta)}
          ${kvRow('Sayahna Sandhya', a.sayahnaSandhya)}
          ${kvRow('Nishita Muhurta', a.nishitaMuhurta)}
        </div>
      </div>
      <div class="card">
        <div class="card-title"><span>Inauspicious Timings</span><span class="badge badge-bad">Ashubha</span></div>
        <div class="kv-list">
          ${kvRow('Rahu Kalam', inausp.rahuKalam)}
          ${kvRow('Gulika Kalam', inausp.gulikaKalam)}
          ${kvRow('Yamagandam', inausp.yamagandam)}
          ${kvRow('Dur Muhurtam', durm)}
        </div>
      </div>
    `;

    renderScheduleTab(day);

    const specialHtml = day.specialYogas.length
      ? day.specialYogas.map((y) =>
          kvRow(
            `${y.name} <span class="badge ${y.auspicious ? 'badge-good' : 'badge-bad'}">${y.auspicious ? 'Good' : 'Caution'}</span>`,
            `${y.start} → ${y.end}`
          )
        ).join('')
      : '<div class="kv-row"><span class="kv-key">No special Siddhi/Amrit yoga transitions today.</span></div>';

    const ex = day.extras;
    document.getElementById('extras-grid').innerHTML = `
      <div class="card">
        <div class="card-title"><span>Special Yogas</span><span class="badge badge-gold">Daily Yogas</span></div>
        <div class="kv-list">${specialHtml}</div>
      </div>
      <div class="card">
        <div class="card-title"><span>Classical Indicators</span><span class="badge badge-gold">Drik Panchang Parity</span></div>
        <div class="kv-list">
          ${kvRow('Gowri Panchangam (Sunrise)', ex.gowriMorning)}
          ${kvRow('Anandadi Yoga', ex.anandadiYoga)}
          ${kvRow('Tamil Yoga', ex.tamilYoga)}
          ${kvRow('Homahuti Deity', ex.homahuti)}
          ${kvRow('Surya Baana', ex.suryaBaana)}
          ${kvRow('Rahu Vasa', ex.rahuVasa)}
          ${kvRow('Nakshatra Shool', ex.nakshatraShool)}
          ${kvRow('Monthly Panchaka', ex.monthlyPanchaka)}
        </div>
      </div>
    `;
  }

  function renderScheduleTab(day) {
    const panel = document.getElementById('schedule-panel');
    if (!panel) return;

    if (activeTab === 'choghadiya') {
      const rows = [
        ...day.choghadiya.day.map((c) => ({ ...c, period: 'Day' })),
        ...day.choghadiya.night.map((c) => ({ ...c, period: 'Night' })),
      ];
      panel.innerHTML = `
        <table>
          <thead><tr><th>Period</th><th>Choghadiya</th><th>Quality</th><th>Time (IST)</th></tr></thead>
          <tbody>
            ${rows.map((r) => `
              <tr>
                <td>${r.period}</td>
                <td><strong>${r.name}</strong></td>
                <td><span class="badge ${r.auspicious ? 'badge-good' : 'badge-bad'}">${r.auspicious ? 'Auspicious' : 'Avoid'}</span></td>
                <td class="mono">${r.start} – ${r.end}</td>
              </tr>
            `).join('')}
          </tbody>
        </table>`;
    } else if (activeTab === 'hora') {
      panel.innerHTML = `
        <table>
          <thead><tr><th>#</th><th>Planetary Lord</th><th>Phase</th><th>Time (IST)</th></tr></thead>
          <tbody>
            ${day.hora.map((h, i) => `
              <tr>
                <td class="mono">${i + 1}</td>
                <td><strong>${h.lord}</strong></td>
                <td>${h.daytime ? 'Day' : 'Night'}</td>
                <td class="mono">${h.start} – ${h.end}</td>
              </tr>
            `).join('')}
          </tbody>
        </table>`;
    } else if (activeTab === 'panchaka') {
      panel.innerHTML = `
        <table>
          <thead><tr><th>Panchaka Type</th><th>Quality</th><th>Time (IST)</th></tr></thead>
          <tbody>
            ${day.panchakaRahita.map((p) => `
              <tr>
                <td><strong>${p.type}</strong></td>
                <td><span class="badge ${p.auspicious ? 'badge-good' : 'badge-bad'}">${p.auspicious ? 'Good' : 'Panchaka'}</span></td>
                <td class="mono">${p.start} – ${p.end}</td>
              </tr>
            `).join('')}
          </tbody>
        </table>`;
    } else if (activeTab === 'udaya') {
      panel.innerHTML = `
        <table>
          <thead><tr><th>Rising Sign (Lagna)</th><th>Time (IST)</th></tr></thead>
          <tbody>
            ${day.udayaLagna.map((u) => `
              <tr>
                <td><strong>${u.sign}</strong></td>
                <td class="mono">${u.start} – ${u.end}</td>
              </tr>
            `).join('')}
          </tbody>
        </table>`;
    }
  }

  document.querySelectorAll('.tab-btn').forEach((btn) => {
    btn.addEventListener('click', () => {
      document.querySelectorAll('.tab-btn').forEach((b) => b.classList.remove('active'));
      btn.classList.add('active');
      activeTab = btn.getAttribute('data-tab') || 'choghadiya';
      if (panchangData) renderScheduleTab(panchangData.days[currentIndex]);
    });
  });

  if (prevBtn) prevBtn.addEventListener('click', () => renderDay(currentIndex - 1));
  if (nextBtn) nextBtn.addEventListener('click', () => renderDay(currentIndex + 1));
  if (todayBtn) {
    todayBtn.addEventListener('click', () => {
      if (!panchangData) return;
      const todayIso = getTodayIstIso();
      const idx = panchangData.days.findIndex((d) => d.date === todayIso);
      renderDay(idx >= 0 ? idx : 0);
    });
  }
  if (datePicker) {
    datePicker.addEventListener('change', (e) => {
      if (!panchangData) return;
      const idx = panchangData.days.findIndex((d) => d.date === e.target.value);
      if (idx >= 0) renderDay(idx);
    });
  }

  function populateCityOptions(filterText = '', selectedSlug = 'new-delhi') {
    if (!citySelect) return;
    const q = filterText.trim().toLowerCase();
    const filtered = citiesList.filter(
      (c) =>
        !q ||
        c.name.toLowerCase().includes(q) ||
        c.state.toLowerCase().includes(q)
    );

    const groups = {
      Default: [],
      'State Capital': [],
      'Major City': [],
    };
    filtered.forEach((c) => {
      (groups[c.category] || groups['Major City']).push(c);
    });

    citySelect.innerHTML = '';
    Object.entries(groups).forEach(([label, items]) => {
      if (!items.length) return;
      const optGroup = document.createElement('optgroup');
      optGroup.label = label === 'Default' ? 'Default' : `${label}s`;
      items.forEach((c) => {
        const opt = document.createElement('option');
        opt.value = c.slug;
        opt.textContent = `${c.name}, ${c.state}`;
        if (c.slug === selectedSlug) opt.selected = true;
        optGroup.appendChild(opt);
      });
      citySelect.appendChild(optGroup);
    });
  }

  function applyCityData(data, targetDateIso) {
    panchangData = data;
    const loc = data.location;
    document.getElementById('location-pill').textContent =
      `${loc.name} • ${loc.latitude.toFixed(2)}°N, ${loc.longitude.toFixed(2)}°E • ${loc.timezone}`;
    document.getElementById('generated-meta').textContent =
      `${data.library} • Updated ${data.generatedAtUtc.slice(0, 10)} UTC`;

    const desiredDate = targetDateIso || getTodayIstIso();
    const idx = data.days.findIndex((d) => d.date === desiredDate);
    renderDay(idx >= 0 ? idx : 0);
  }

  function loadCity(slug, preserveDate = false) {
    const targetDate =
      preserveDate && panchangData && panchangData.days[currentIndex]
        ? panchangData.days[currentIndex].date
        : getTodayIstIso();

    localStorage.setItem('jyotish-panchang-city', slug);
    if (cityCache[slug]) {
      applyCityData(cityCache[slug], targetDate);
      return;
    }

    fetch(`data/cities/${slug}.json`, { cache: 'no-cache' })
      .then((res) => {
        if (!res.ok) throw new Error(`Failed to load city data for ${slug}`);
        return res.json();
      })
      .then((data) => {
        cityCache[slug] = data;
        applyCityData(data, targetDate);
      })
      .catch((err) => {
        document.getElementById('selected-date-heading').textContent = 'Unable to load Panchang data';
        document.getElementById('samvatsara-meta').textContent = err.message;
      });
  }

  if (citySelect) {
    citySelect.addEventListener('change', (e) => {
      if (e.target.value) loadCity(e.target.value, true);
    });
  }

  if (citySearch) {
    citySearch.addEventListener('input', (e) => {
      const currentSlug = (citySelect && citySelect.value) || 'new-delhi';
      populateCityOptions(e.target.value, currentSlug);
      if (citySelect && citySelect.options.length === 1) {
        const onlySlug = citySelect.options[0].value;
        if (onlySlug !== currentSlug) {
          citySelect.value = onlySlug;
          loadCity(onlySlug, true);
        }
      }
    });
  }

  fetch('data/cities.json', { cache: 'no-cache' })
    .then((res) => {
      if (!res.ok) throw new Error('Failed to load cities index');
      return res.json();
    })
    .then((indexData) => {
      citiesList = indexData.cities || [];
      const savedCity = localStorage.getItem('jyotish-panchang-city');
      const initialSlug = citiesList.some((c) => c.slug === savedCity)
        ? savedCity
        : (indexData.defaultSlug || 'new-delhi');
      populateCityOptions('', initialSlug);
      if (citySelect) citySelect.value = initialSlug;
      loadCity(initialSlug, false);
    })
    .catch((err) => {
      document.getElementById('selected-date-heading').textContent = 'Unable to load Cities index';
      document.getElementById('samvatsara-meta').textContent = err.message;
    });
})();
