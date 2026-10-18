const records = [
  { id: '#ENV-94821', image: 'PET_BOTTLE_01', type: 'ขวดพลาสติก PET', confidence: 98.4, location: '13.7367° N, 100.5231° E', area: 'เขตปทุมวัน', time: '14:24:10 น.', icon: '♻' },
  { id: '#ENV-94820', image: 'GLASS_AMBER_04', type: 'ขวดแก้วสีชา', confidence: 95.1, location: '13.7225° N, 100.5830° E', area: 'เขตคลองเตย', time: '14:21:45 น.', icon: '◉' },
  { id: '#ENV-94819', image: 'ALU_CAN_12', type: 'กระป๋องอะลูมิเนียม', confidence: 97.8, location: '13.8012° N, 100.5532° E', area: 'เขตจตุจักร', time: '14:18:02 น.', icon: '◌' },
  { id: '#ENV-94818', image: 'PAPER_BOX_06', type: 'กระดาษลัง', confidence: 92.6, location: '13.7541° N, 100.5018° E', area: 'เขตพระนคร', time: '14:15:38 น.', icon: '▤' },
];
const queue = [
  { id: '#WV-8921', name: 'กานดา นวมินทร์', type: 'พลาสติกใส PET', weight: '0.80 กก.', confidence: '94.2%', status: 'รอการตรวจ', time: '4 นาทีที่แล้ว', art: '♻' },
  { id: '#WV-8920', name: 'วิรศักดิ์ สนามนิตย์', type: 'กระป๋องอะลูมิเนียม', weight: '1.45 กก.', confidence: '78.4%', status: 'สงสัยซ้ำซ้อน', time: '8 นาทีที่แล้ว', art: '◉' },
  { id: '#WV-8919', name: 'สมคิด ประชาชื่น', type: 'กล่องกระดาษลูกฟูก', weight: '4.10 กก.', confidence: '96.1%', status: 'ปกติ', time: '12 นาทีที่แล้ว', art: '▤' },
];
const root = document.querySelector('#view-root');
const navButtons = [...document.querySelectorAll('.nav-item')];
let activeView = 'overview';
let activeFilter = 'ทั้งหมด';
let query = '';
let toastTimer;

const tag = (text, icon = '●') => `<span class="mini-tag"><span class="status-dot"></span>${icon === '●' ? '' : icon + ' '}${text}</span>`;
const metric = (icon, value, label, foot, tone = '') => `
  <article class="panel metric-card">
    <div class="metric-top"><span class="metric-icon ${tone}">${icon}</span><span class="type-pill">${foot.split(' ')[0]}</span></div>
    <div class="metric-value">${value}</div><div class="metric-label">${label}</div>
    <div class="metric-foot">${foot}</div>
  </article>`;

function tableRows(list) {
  if (!list.length) return '<tr><td colspan="6" class="empty-row">ไม่พบรายการที่ตรงกับคำค้นหา</td></tr>';
  return list.map(row => `<tr>
    <td class="id-cell">${row.id}</td><td><strong>${row.icon} &nbsp;${row.image}</strong></td>
    <td><span class="type-pill">${row.type}</span></td>
    <td><span class="confidence">${row.confidence}%<i style="background:linear-gradient(90deg,#007653 ${row.confidence}%,#e5e9f1 ${row.confidence}%)"></i></span></td>
    <td>${row.location}<br><small>${row.area}</small></td><td>${row.time}<br><small>1 นาทีที่แล้ว</small></td>
  </tr>`).join('');
}

function renderOverview() {
  const visible = records.filter(record => `${record.id} ${record.image} ${record.type} ${record.area}`.toLowerCase().includes(query.toLowerCase()));
  root.innerHTML = `
    <section class="panel toolbar-panel">
      <div class="toolbar-copy">
        <h1><span class="status-dot"></span> ศูนย์ควบคุมและวิเคราะห์ขยะอัจฉริยะ (GIS Operation Center)</h1>
        <div class="mini-tags">${tag('YOLOv8 v4.2 Inference: ปกติ (38 FPS)', '↻')}${tag('PostGIS Spatial DB v3.4: ซิงค์เรียลไทม์', '▤')}</div>
      </div><div class="toolbar-date">อัปเดตล่าสุด<br><strong>เมื่อ 12 วินาทีที่แล้ว</strong></div>
      <button class="soft-button" data-action="refresh">↻ รีเฟรช</button>
    </section>
    <section class="metrics">
      ${metric('▣','14,820','ปริมาณขยะสะสมรวม','↗ +18.4% เทียบกับสัปดาห์ก่อน')}
      ${metric('✿','28,950','บันทึกภาพขยะทั้งหมด','◎ ความแม่นยำ AI 96.2%','blue')}
      ${metric('♧','22,230','ลดก๊าซเรือนกระจก CO₂e','♧ เทียบเท่าต้นไม้ 2,470 ต้น','mint')}
      ${metric('♟','3,240','อาสาสมัครในพื้นที่','⌖ เฝ้าระวัง 18 จุดยุทธศาสตร์','blue')}
    </section>
    <section class="dashboard-grid">
      <article class="panel map-panel">
        <div class="section-heading"><div><h2>◇ แผนที่ระบบสารสนเทศทางภูมิศาสตร์ (GIS &amp; Heatmap)</h2><p>ข้อมูลการคัดแยกและจุดเสี่ยงในพื้นที่กรุงเทพมหานคร</p></div><span class="type-pill">กรุงเทพฯ และปริมณฑล</span></div>
        <div class="map-controls"><button class="map-chip active" data-map="ความร้อน (Heatmap)">ความร้อน (Heatmap)</button><button class="map-chip" data-map="พิกัดจุด (Pin)">พิกัดจุด (Pin)</button><button class="map-chip" data-map="ขอบเขต Geofence">ขอบเขต Geofence</button><button class="soft-button" data-action="zoom">＋</button><button class="soft-button" data-action="zoom">−</button></div>
        <div class="map-visual" id="map-visual"><div class="map-river"></div>
          <span class="map-label l1">NONTHABURI · BANGKOK</span><span class="map-label l2">HUAI KHWANG</span><span class="map-label l3">RAT BURANA</span><span class="map-label l4">BANG SUE</span>
          <span class="map-pin p1"><span>♻</span></span><span class="map-pin p2"><span>▤</span></span><span class="map-pin p3"><span>✿</span></span>
          <span class="map-caption c1">● จุดคัดแยก: จุดรีไซเคิล PET (2.8 ตัน)</span><span class="map-caption c2">● คลองเตย: ขยะหนาแน่นสูง (4.1 ตัน)</span><span class="map-caption c3">● บางนา: เขตคัดแยกเชิงรุก (1.9 ตัน)</span>
          <div class="legend"><div class="legend-title"><span>สัดส่วนประเภทขยะตรวจจับ</span><span>100% รวม</span></div>
            <div class="legend-row"><i></i>ขวดพลาสติกใส PET <b>42% (6,224 กก.)</b></div><div class="legend-row"><i style="background:#626b84"></i>ขวดแก้วและเศษแก้ว <b>22% (3,260 กก.)</b></div><div class="legend-row"><i style="background:#869288"></i>กระดาษและลัง <b>20% (2,964 กก.)</b></div><div class="legend-row"><i style="background:#50d9a4"></i>กระป๋องอะลูมิเนียม <b>16% (2,372 กก.)</b></div>
          </div>
        </div>
      </article>
      <div class="right-stack">
        <article class="panel chart-card"><h2>แนวโน้มขยะรายสัปดาห์</h2><p>เฉลี่ย 2.25 ตัน/วัน <span class="type-pill">รวม 15.75 ตัน</span></p>
          <div class="bar-chart">${[58,72,84,64,80,100,82].map((h,i)=>`<div class="bar-col"><span>${(h/32).toFixed(1)}</span><i class="bar" style="height:${h}%"></i><span>${['จ.','อ.','พ.','พฤ.','ศ.','ส.','อา.'][i]}</span></div>`).join('')}</div>
          <div class="chart-foot"><span>ยอดสูงสุด: เสาร์ (2.9 ตัน)</span><b>อัตราคัดแยกสำเร็จ 94.8%</b></div>
        </article>
        <article class="panel leader-card"><h2>🏆 กิจกรรมยอดนิยมสูงสุด</h2>
          ${[['1','โครงการคืนความสะอาดเจ้าพระยา','เขตปทุมวัน · 1,120 ผู้เข้าร่วม','4.2 ตัน'],['2','แยกแลกแต้ม ม.เกษตรศาสตร์','เขตจตุจักร · 890 ผู้เข้าร่วม','3.1 ตัน'],['3','พลาสติกคืนรอยยิ้ม ชุมชนเจริญ','เขตบางรัก · 640 ผู้เข้าร่วม','2.4 ตัน']].map(x=>`<div class="leader-row"><span class="leader-rank">${x[0]}</span><div><strong>${x[1]}</strong><small>${x[2]}</small></div><b>${x[3]}</b></div>`).join('')}
        </article>
      </div>
    </section>
    <section class="panel table-panel">
      <div class="table-head"><div><h2>◉ พิกัดและรายการตรวจจับล่าสุดแบบเรียลไทม์</h2><p>บันทึกผ่านเซนเซอร์เครือข่ายและแอปพลิเคชันอาสาสมัครภาคสนาม</p></div>
        <div class="table-tools"><label class="search-box">⌕ <input id="record-search" value="${escapeHtml(query)}" placeholder="ค้นหารหัสหรือประเภทขยะ..." /></label><button class="soft-button" data-action="filter">⚑ กรอง</button><button class="soft-button" data-action="csv">⇩ ส่งออก CSV</button></div></div>
      <table class="data-table"><thead><tr><th>รหัสรายการ</th><th>ภาพสแกน AI</th><th>ประเภทขยะ</th><th>ความเชื่อมั่น</th><th>พิกัดภูมิศาสตร์ (GIS)</th><th>เวลาที่ตรวจพบ</th></tr></thead><tbody>${tableRows(visible)}</tbody></table>
      <div class="table-footer"><span>แสดง 1 - ${visible.length} จากทั้งหมด 28,950 รายการ</span><div class="pagination"><button>ก่อนหน้า</button><button class="active">1</button><button>2</button><button>3</button><button>…</button><button>ถัดไป</button></div></div>
    </section>`;
}

function renderReview() {
  const cards = queue.filter(item => activeFilter === 'ทั้งหมด' || item.status === activeFilter);
  root.innerHTML = `
    <section class="panel toolbar-panel"><div class="toolbar-copy"><h1>✿ ตรวจสอบความถูกต้องด้วย AI</h1><p>ตรวจทานภาพคัดแยกขยะที่ AI วิเคราะห์ ก่อนอนุมัติคะแนนสะสมให้สมาชิก</p><div class="mini-tags">${tag('YOLOv8-Waste v4.2 · mAP 91.8%')}${tag('ระบบคัดแยกอัตโนมัติพร้อมทำงาน')}</div></div><button class="soft-button" data-action="refresh">↻ รีเฟรชคิว</button></section>
    <div class="filters">${['ทั้งหมด','รอการตรวจ','สงสัยซ้ำซ้อน','ปกติ'].map(label=>`<button class="filter-chip ${activeFilter===label?'active':''}" data-filter="${label}">${label} <b>${label==='ทั้งหมด'?14:label==='รอการตรวจ'?3:label==='สงสัยซ้ำซ้อน'?2:9}</b></button>`).join('')}</div>
    <div class="review-list">${cards.map((item,index)=>`<article class="panel review-card"><div class="review-card-head"><span class="review-icon">♻</span><div class="review-title"><h2>${item.id} &nbsp; ${item.name}</h2><p>${item.status} · ${item.type} · ${item.weight} &nbsp; ◷ ${item.time}</p></div><span class="${item.status==='สงสัยซ้ำซ้อน'?'risk-tag':'type-pill'}">${item.confidence} AI</span></div>
      <div class="review-content"><div class="evidence"><div class="evidence-art">${item.art}<span class="map-caption c1">${item.type}</span></div><small>1920×1080 · ไม่พบภาพซ้ำในระบบ (Zero Duplicate)</small></div><div class="evidence"><div class="evidence-art">${item.art}<span class="map-caption c1">${item.id}</span></div><small>บันทึกเมื่อ ${item.time} · ตรวจพิกัด GPS แล้ว</small></div><div class="analysis-box"><h3>ผลการตรวจสอบ AI</h3><p>ความเชื่อมั่นโมเดล YOLOv8</p><div class="analysis-score">${item.confidence}</div><p>✓ ตรวจสอบประเภทวัสดุและน้ำหนักแล้ว</p><p>✓ ผ่านการตรวจพิกัดและ EXIF</p><p>✓ ไม่พบรูปภาพซ้ำในระบบ</p></div></div>
      <div class="review-actions"><button class="danger-button" data-action="reject" data-id="${item.id}">⊗ ปฏิเสธคำขอ</button><button class="soft-button" data-action="edit" data-id="${item.id}">☷ ปรับปรุงข้อมูล</button><button class="primary-button" data-action="approve" data-id="${item.id}">✓ อนุมัติคำขอ (+${index===0?'80':'120'} แต้ม)</button></div></article>`).join('') || '<div class="panel review-card">ไม่มีรายการในหมวดนี้</div>'}</div>
    <section class="metrics">${metric('◷','32 วินาที','ความเร็วเฉลี่ยต่อเคส','ตรวจสอบเรียลไทม์')}${metric('✓','186','อนุมัติแล้ววันนี้','บรรลุ 93% ของเป้าหมาย','mint')}${metric('◎','98.4%','ความแม่นยำ AI','แก้ไขประเภทเพียง 3 เคส','blue')}${metric('▤','14','รายการรอประเมิน','คิวปัจจุบัน')}</section>`;
}

function renderAlerts() {
  root.innerHTML = `
    <section class="panel toolbar-panel"><div class="toolbar-copy"><h1>♧ ตรวจจับการทุจริตและเฝ้าระวัง</h1><p>ระบบตรวจจับความผิดปกติแบบเรียลไทม์ เพื่อความโปร่งใสและเป็นธรรมแก่สมาชิก</p><div class="mini-tags">${tag('Heuristic + pHash 0.92')}${tag('PostgreSQL GIS Synced')}</div></div><button class="soft-button" data-action="refresh">↻ รีเฟรชฐานข้อมูล</button></section>
    <section class="metrics">${metric('⚠','6','รายการน่าสงสัยวันนี้','↑ +2 จากชั่วโมงก่อน')}${metric('⌖','3','พิกัดหลุด Geofence','ตรวจจับ GPS จำลอง','blue')}${metric('▣','2','ภาพถ่ายซ้ำ (pHash)','ความคล้ายเกิน 95%')}${metric('⚖','1','น้ำหนักผิดสัดส่วน','เกินเกณฑ์ 3-Sigma','mint')}</section>
    <div class="filters">${['ทั้งหมด','ภาพซ้ำ','พิกัด GPS','น้ำหนัก'].map((x,i)=>`<button class="filter-chip ${i===0?'active':''}" data-filter="${x}">${x} (${[6,2,3,1][i]})</button>`).join('')}</div>
    <h2 class="page-heading">เคสวิกฤตที่ต้องพิจารณาเร่งด่วน</h2>
    <article class="panel review-card"><div class="review-card-head"><span class="review-icon" style="background:#ffe2df;color:#b63532">⚠</span><div class="review-title"><h2>#FRAUD-2024-8841 &nbsp; การใช้รูปภาพซ้ำซ้อนผ่านการตัดต่อและหมุนภาพ</h2><p>ผู้ใช้งาน: ธนกร ชัยมงคล · ตรวจพบความคล้ายของภาพ 99.1%</p></div><span class="risk-tag">ความเสี่ยงสูง</span></div><div class="review-content"><div class="evidence"><div class="evidence-art">♻</div><small>ภาพใหม่ที่ส่งเข้าตรวจสอบ · 14:22 น.</small></div><div class="evidence"><div class="evidence-art">♻</div><small>ภาพใกล้เคียงในคลัง · 12 วันก่อน</small></div><div class="analysis-box"><h3>ผลวิเคราะห์ Edge &amp; Hash</h3><div class="analysis-score">99.1%</div><p>Hamming Distance: 1 (วิกฤต)</p><p>ตรวจพบการหมุนภาพและลบ EXIF Data</p></div></div><div class="review-actions"><button class="soft-button" data-action="review">ตรวจสอบเคส</button><button class="danger-button" data-action="suspend">ระงับสิทธิ์ชั่วคราว</button><button class="danger-button" data-action="reject">ปฏิเสธทันที</button></div></article>
    <article class="panel review-card"><div class="review-card-head"><span class="review-icon">⌖</span><div class="review-title"><h2>#FRAUD-2024-8842 &nbsp; พิกัดหลุด Geofence และจำลอง GPS</h2><p>ผู้ใช้งาน: วราภรณ์ สุขใจ · พิกัดห่างจากเขตรับขยะ 1.4 กม.</p></div><span class="risk-tag">ความเสี่ยง 88.5%</span></div><div class="map-visual" style="min-height:220px;margin-top:15px;border-radius:12px"><span class="map-caption c1">พิกัดที่ได้รับอนุญาต: กรุงเทพฯ</span><span class="map-caption c2">พิกัดที่ส่งจากอุปกรณ์: นอกเขต</span></div><div class="review-actions"><button class="soft-button" data-action="suspend">ระงับสิทธิ์ชั่วคราว</button><button class="danger-button" data-action="reject">ปฏิเสธทันที</button></div></article>`;
}

function renderActivities() {
  const items = [['ENV-BKK-021','โครงการรักษ์คลองเตยมุ่งสู่ชุมชนริม น้ำ','กำลังดำเนินงาน','650 ม.','142','1,840','71%'],['ENV-CHO-009','โครงการเก็บขยะชายหาดบางแสน','กำลังดำเนินงาน','800 ม.','389','4,120','94%'],['ENV-BKK-014','สวนรถไฟ Zero-Waste Urban Forest','ปิดกิจกรรมแล้ว','500 ม.','250','2,650','100%']];
  root.innerHTML = `
    <section class="panel toolbar-panel"><div class="toolbar-copy"><h1>▥ จัดการกิจกรรมและพื้นที่ Geofence</h1><p>ติดตามพิกัด GPS ตรวจสอบพื้นที่จัดเก็บและรายงานผลโครงการ</p></div><button class="primary-button" data-action="new-activity">＋ สร้างกิจกรรมใหม่</button></section>
    <div class="filters"><label class="search-box">⌕ <input id="activity-search" placeholder="ค้นหาชื่อโครงการหรือรหัสกิจกรรม..." /></label>${['ทั้งหมด (14)','กำลังดำเนินงาน (8)','ปิดกิจกรรมแล้ว (6)'].map((x,i)=>`<button class="filter-chip ${i===0?'active':''}" data-filter="${x}">${x}</button>`).join('')}</div>
    <section class="activity-grid">${items.map(item=>`<article class="panel activity-card"><span class="type-pill">${item[0]} · ${item[2]}</span><h2>${item[1]}</h2><div class="activity-map">⌖ &nbsp; Geofence รัศมี ${item[3]}</div><div class="activity-stats"><span>อาสาสมัครเช็กอิน<strong>${item[4]} คน</strong></span><span>ขยะสะสมที่ตรวจแล้ว<strong>${item[5]} กก.</strong></span></div><div class="progress-label"><span>ความคืบหน้าตามเป้าหมาย</span><b>${item[6]}</b></div><div class="progress-track"><i style="width:${item[6]}"></i></div><div class="activity-buttons"><button data-action="edit">⌖ แก้ไขพิกัด</button><button data-action="map">⌖ แผนที่ขยาย</button><button data-action="report">▣ ดูรายงาน</button></div></article>`).join('')}</section>
    <section class="export-grid" style="margin-top:17px"><article class="panel chart-card"><h2>⇩ ศูนย์ส่งออกข้อมูลและชุดรายงาน</h2><p>เลือกช่วงเวลาและรูปแบบไฟล์ข้อมูล</p><div class="filters">${['สัปดาห์นี้','ประจำเดือนนี้','กำหนดเอง'].map((x,i)=>`<button class="filter-chip ${i===0?'active':''}" data-filter="${x}">${x}</button>`).join('')}</div><label class="export-option"><input type="radio" name="format" value="Excel" checked> Microsoft Excel (.xlsx)<small>สรุปแต้ม Eco-Points และรายชื่ออาสาสมัคร</small></label><label class="export-option"><input type="radio" name="format" value="CSV"> Raw Data GIS &amp; AI (.csv)<small>ข้อมูลพิกัด GPS และผลวิเคราะห์ AI YOLOv8</small></label><label class="export-option"><input type="radio" name="format" value="PDF"> หนังสือรับรอง CO₂e PDF (.pdf)<small>เอกสารการลดก๊าซเรือนกระจกพร้อม Audit Trail</small></label><button class="primary-button" data-action="export">⇩ สร้างและส่งออกไฟล์ข้อมูล</button></article>
    <article class="panel chart-card"><h2>◷ ประวัติการดาวน์โหลดล่าสุด</h2><div class="leader-row"><span class="leader-rank">▤</span><div><strong>ENV_KhlongToei_Jul2025.xlsx</strong><small>โดย จนท. ธีรเดช · 4.2 MB</small></div></div><div class="leader-row"><span class="leader-rank">‹›</span><div><strong>Raw_YOLOv8_Detections_BKK.csv</strong><small>โดย จนท. มงคล · 18.7 MB</small></div></div><div class="leader-row"><span class="leader-rank">▧</span><div><strong>BMA_CarbonCredit_Q2_Report.pdf</strong><small>โดย จนท. นภัสสร · 2.1 MB</small></div></div></article></section>`;
}

function renderSettings() {
  root.innerHTML = `<section class="panel toolbar-panel"><div class="toolbar-copy"><h1>☷ ตั้งค่าระบบ</h1><p>ตั้งค่าการทำงานของระบบ EnVaste Officer Platform</p></div><button class="primary-button" data-action="save-settings">บันทึกการตั้งค่า</button></section>
  <section class="settings-grid" style="margin-top:17px"><article class="panel chart-card"><h2>การเชื่อมต่อและระบบ AI</h2><div class="settings-row"><span>YOLOv8-Waste v4.2</span><span class="type-pill">กำลังทำงาน</span></div><div class="settings-row"><span>ความแม่นยำขั้นต่ำสำหรับแจ้งเตือน</span><input type="number" value="85" min="1" max="100" style="width:70px;padding:7px;border:1px solid var(--line);border-radius:8px">%</div><div class="settings-row"><span>เปิดตรวจจับภาพซ้ำอัตโนมัติ</span><input class="toggle" type="checkbox" checked></div><div class="settings-row"><span>ซิงค์ฐานข้อมูล PostGIS แบบเรียลไทม์</span><input class="toggle" type="checkbox" checked></div></article>
  <article class="panel chart-card"><h2>การแจ้งเตือนและความเป็นส่วนตัว</h2><div class="settings-row"><span>แจ้งเตือนเมื่อพบกิจกรรมผิดปกติ</span><input class="toggle" type="checkbox" checked></div><div class="settings-row"><span>สรุปรายงานประจำวันทางอีเมล</span><input class="toggle" type="checkbox"></div><div class="settings-row"><span>บันทึก Audit Trail สำหรับการส่งออก</span><input class="toggle" type="checkbox" checked></div><div class="settings-row"><span>มาตรฐานข้อมูลส่วนบุคคล</span><span class="type-pill">PDPA · พ.ศ. 2562</span></div></article></section>`;
}

function escapeHtml(value) {
  return value.replace(/[&<>"']/g, char => ({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[char]));
}

function render() {
  navButtons.forEach(button => button.classList.toggle('active', button.dataset.view === activeView));
  if (activeView === 'overview') renderOverview();
  if (activeView === 'review') renderReview();
  if (activeView === 'alerts') renderAlerts();
  if (activeView === 'activities') renderActivities();
  if (activeView === 'settings') renderSettings();
}

function showToast(message) {
  const toast = document.querySelector('#toast');
  toast.textContent = message;
  toast.classList.add('show');
  clearTimeout(toastTimer);
  toastTimer = setTimeout(() => toast.classList.remove('show'), 2600);
}

function showModal(title, message, confirmLabel = 'ตกลง') {
  const modalRoot = document.querySelector('#modal-root');
  modalRoot.innerHTML = `<div class="modal-backdrop" data-action="close-modal"><section class="modal" role="dialog" aria-modal="true" aria-labelledby="modal-title"><h2 id="modal-title">${title}</h2><p>${message}</p><div class="modal-actions"><button class="soft-button" data-action="close-modal">ยกเลิก</button><button class="primary-button" data-action="confirm-modal">${confirmLabel}</button></div></section></div>`;
}

function downloadCsv() {
  const rows = [['รหัสรายการ','ภาพ AI','ประเภทขยะ','ความเชื่อมั่น','พิกัด','เขต'], ...records.map(row => [row.id,row.image,row.type,`${row.confidence}%`,row.location,row.area])];
  const csv = '\ufeff' + rows.map(row => row.map(value => `"${String(value).replaceAll('"','""')}"`).join(',')).join('\r\n');
  const link = document.createElement('a');
  link.href = URL.createObjectURL(new Blob([csv], { type: 'text/csv;charset=utf-8' }));
  link.download = 'envaste-detections.csv';
  link.click();
  setTimeout(() => URL.revokeObjectURL(link.href), 1000);
  showToast('ดาวน์โหลดรายงาน CSV เรียบร้อยแล้ว');
}

document.addEventListener('click', event => {
  const nav = event.target.closest('[data-view]');
  if (nav) {
    activeView = nav.dataset.view;
    render();
    document.querySelector('.sidebar').classList.remove('open');
    return;
  }
  const filter = event.target.closest('[data-filter]');
  if (filter && activeView === 'review') {
    activeFilter = filter.dataset.filter;
    render();
    return;
  }
  const mapMode = event.target.closest('[data-map]');
  if (mapMode) {
    document.querySelectorAll('.map-chip').forEach(button => button.classList.toggle('active', button === mapMode));
    showToast(`แสดงชั้นข้อมูล: ${mapMode.dataset.map}`);
    return;
  }
  const button = event.target.closest('[data-action]');
  if (!button) return;
  const { action, id } = button.dataset;
  if (action === 'csv') { downloadCsv(); return; }
  if (action === 'refresh') { showToast('ซิงค์ข้อมูลล่าสุดเรียบร้อยแล้ว'); return; }
  if (action === 'zoom') { showToast('ปรับระดับการซูมแผนที่แล้ว'); return; }
  if (action === 'approve') { showModal('ยืนยันการอนุมัติ', `ยืนยันอนุมัติรายการ ${id} และเพิ่มคะแนนให้สมาชิกหรือไม่?`, 'อนุมัติ'); return; }
  if (action === 'confirm-modal') { document.querySelector('#modal-root').innerHTML = ''; showToast('บันทึกการดำเนินการเรียบร้อยแล้ว'); return; }
  if (action === 'close-modal') { document.querySelector('#modal-root').innerHTML = ''; return; }
  if (action === 'reject') { showModal('ยืนยันการปฏิเสธ', `ต้องการปฏิเสธรายการ ${id || 'นี้'} หรือไม่? การดำเนินการจะถูกบันทึกใน Audit Trail`, 'ปฏิเสธคำขอ'); return; }
  if (action === 'edit') { showModal('ปรับปรุงข้อมูลรายการ', `แก้ไขประเภทขยะ น้ำหนัก และข้อมูลที่เกี่ยวข้องของ ${id || 'กิจกรรมนี้'}`, 'บันทึก'); return; }
  if (action === 'suspend') { showModal('ระงับสิทธิ์ชั่วคราว', 'บันทึกเหตุผลและระงับการรับคะแนนชั่วคราวระหว่างตรวจสอบเคสนี้หรือไม่?', 'ระงับสิทธิ์'); return; }
  if (action === 'new-activity') { showModal('สร้างกิจกรรมใหม่', 'กรอกชื่อกิจกรรม พื้นที่ Geofence วันเวลา และจำนวนอาสาสมัครเป้าหมาย', 'สร้างกิจกรรม'); return; }
  if (action === 'export') { const format = document.querySelector('[name="format"]:checked')?.value || 'Excel'; showToast(`เตรียมรายงาน ${format} และบันทึก Audit Trail แล้ว`); return; }
  if (action === 'report') { showModal('สรุปผลกิจกรรม', 'อาสาสมัคร 142 คน · คัดแยกขยะแล้ว 1,840 กก. · ความคืบหน้า 71%', 'ส่งออกรายงาน'); return; }
  if (action === 'map') { showToast('เปิดแผนที่ Geofence ของกิจกรรม'); return; }
  if (action === 'save-settings') { showToast('บันทึกการตั้งค่าระบบแล้ว'); return; }
  if (action === 'filter') { showToast('เลือกตัวกรองข้อมูล'); return; }
  if (action === 'review') { showToast('เปิดรายละเอียดเคสเพื่อตรวจสอบ'); return; }
});

document.addEventListener('input', event => {
  if (event.target.id === 'record-search') {
    query = event.target.value;
    const visible = records.filter(record => `${record.id} ${record.image} ${record.type} ${record.area}`.toLowerCase().includes(query.toLowerCase()));
    const body = document.querySelector('.data-table tbody');
    if (body) body.innerHTML = tableRows(visible);
  }
  if (event.target.id === 'activity-search') {
    const term = event.target.value.toLowerCase();
    document.querySelectorAll('.activity-card').forEach(card => card.hidden = !card.textContent.toLowerCase().includes(term));
  }
});

document.querySelector('#notify').addEventListener('click', () => showToast('มี 3 รายการที่ต้องตรวจสอบ'));
document.querySelector('#mobile-menu').addEventListener('click', () => {
  document.querySelector('.sidebar').classList.toggle('open');
});
render();
