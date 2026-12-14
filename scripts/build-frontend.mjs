import fs from 'node:fs';
import path from 'node:path';
import {publishAssets} from './publish-assets.mjs';
import {convertSeasonAssets} from './convert-assets.mjs';

const root = process.cwd();
const output = path.join(root, 'dist');
const backendRaw = (process.env.BACKEND_URL || '').trim();

if (!backendRaw) {
  throw new Error('Falta BACKEND_URL. Configura en Netlify la URL publica de Railway, por ejemplo https://tu-api.up.railway.app');
}

let backendUrl;
try {
  backendUrl = new URL(backendRaw);
} catch {
  throw new Error('BACKEND_URL no es una URL valida: ' + backendRaw);
}

if (!['https:', 'http:'].includes(backendUrl.protocol)
    || backendUrl.username || backendUrl.password
    || backendUrl.pathname !== '/' || backendUrl.search || backendUrl.hash) {
  throw new Error('BACKEND_URL debe ser el origen de Railway, sin ruta, parametros ni credenciales: https://tu-api.up.railway.app');
}

fs.rmSync(output, { recursive: true, force: true });
fs.mkdirSync(output, { recursive: true });

for (const folder of ['Driver_photos', 'Team_photos', 'Logos']) {
  fs.cpSync(path.join(root, folder), path.join(output, folder), { recursive: true });
}
fs.cpSync(path.join(root, 'public', 'styles'), path.join(output, 'styles'), { recursive: true });
fs.copyFileSync(path.join(root, 'scripts', 'admin-fetch.js'), path.join(output, 'admin-fetch.js'));
fs.copyFileSync(path.join(root, 'scripts', 'f1-ui.js'), path.join(output, 'f1-ui.js'));

await convertSeasonAssets(path.join(root,'public','assets'),path.join(output,'assets'));
publishAssets(root,output);
for (const name of ['f1-media.js','f1-dashboard.js']) fs.copyFileSync(path.join(root,'scripts',name),path.join(output,name));

const redirects = ['/api/* ' + backendUrl.origin + '/api/:splat 200'];
const pagesDir = path.join(root, 'pages');
const pages = fs.readdirSync(pagesDir).filter(name => name.endsWith('.html')).sort();

for (const name of pages) {
  let html = fs.readFileSync(path.join(pagesDir, name), 'utf8');
  html = html.replace(/href=(["'])styles\/style\.css\1/g, 'href="/styles/style.css"');
  html = html.replace(/<\/head>/i, '<script src="/assets/manifest.js"></script><script src="/assets/cars-catalog.js"></script><script src="/f1-media.js"></script></head>');
  if (name !== 'repeticiones.html') {
    // Keep existing script bindings, but add the global responsive Paddock skin.
    html = html.replaceAll('/Logos/LogoF1.png', '/Logos/F1.png');
    html = html.replace(/<\/head>/i,
      '<link rel="stylesheet" href="/styles/f1-premium.css"><script src="/f1-ui.js" defer></script><script src="/f1-dashboard.js" defer></script></head>');
    html = html.replace(/<head\b[^>]*>/i, match => match + '\n  <script src="/admin-fetch.js"></script>');
  }
  html = html.replace(/<\/head>/i, '<link rel="stylesheet" href="/styles/f1-dashboard.css"></head>');
  // Only the diagnostic page receives the public backend origin (no secrets).
  if (name === 'diagnostico.html') {
    html = html.replaceAll('__F1_BACKEND_ORIGIN__', backendUrl.origin);
  }
  const targetName = name === 'categories.html' ? 'index.html' : name;
  fs.writeFileSync(path.join(output, targetName), html, 'utf8');

  if (name !== 'categories.html') {
    const route = name.slice(0, -5);
    redirects.push('/' + route + ' /' + name + ' 200');
    redirects.push('/' + route + '/ /' + name + ' 200');
  }
}

// Compatibilidad con la ruta original de Express (archivo gran_Premio.html).
redirects.push('/granPremio /gran_Premio.html 200');
redirects.push('/granPremio/ /gran_Premio.html 200');
fs.writeFileSync(path.join(output, '_redirects'), redirects.join('\n') + '\n');
console.log('Frontend construido: ' + pages.length + ' paginas, recursos multimedia y API proxy -> ' + backendUrl.origin);
