// Express serves public directly, without the Netlify asset manifest.
function renderDriverHelmet(name) {
  const grid = [
  "Charles Leclerc",
  "Lewis Hamilton",
  "Andrea Kimi Antonelli",
  "George Russell",
  "Lando Norris",
  "Oscar Piastri",
  "Max Verstappen",
  "Isack Hadjar",
  "Valtteri Bottas",
  "Sergio Pérez",
  "Nico Hülkenberg",
  "Gabriel Bortoleto",
  "Carlos Sainz Jr",
  "Alex Albon",
  "Fernando Alonso",
  "Lance Stroll",
  "Pierre Gasly",
  "Franco Colapinto",
  "Esteban Ocon",
  "Oliver Bearman",
  "Liam Lawson",
  "Arvid Lindblad"
];
  const normalize = value => value.normalize('NFD').replace(/[\u0300-\u036f]/g,'').toLowerCase().replace(/[^a-z]/g,'');
  const aliases = {alexanderalbon:'alexalbon',kimiantonelli:'andreakimiantonelli',carlossainz:'carlossainzjr',olliebearman:'oliverbearman',checoperez:'sergioperez'};
  const key = normalize(name);
  const driver = grid.find(n => normalize(n)===(aliases[key] || key));
  const container = document.getElementById('driverHelmet');
  container.replaceChildren();
  container.hidden = !driver;
  if (!driver) return;
  const folder = encodeURIComponent(driver);
  const img = new Image();
  img.width = 192;
  img.className = 'rounded-lg mt-3';
  img.onerror = () => {container.hidden = true;};
  const select = document.createElement('select');
  select.className = 'bg-neutral-900 text-white rounded p-1';
  select.setAttribute('aria-label','Temporada del casco');
  select.add(new Option('Casco · 2026','2026'));
  if (driver === 'Sergio Pérez') {
    for (let year=2024;year>=2011;year--) select.add(new Option('Casco · '+year,year));
  }
  function show(){
    img.alt = 'Casco de '+driver+' · '+select.value;
    img.src = select.value==='2026' ? '/assets/helmets/'+folder+'/2026.jpg'
      : '/Driver_photos/'+folder+'/helmet/'+select.value+'.png';
  }
  select.onchange = show;
  container.append(img,select.length>1 ? select : document.createTextNode('Casco · 2026'));
  show();
}
