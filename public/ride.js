// The shared ride page (/ride/{id}), loaded by ride.html. Kept out of the HTML
// so the Hosting CSP needs no 'unsafe-inline' for scripts.
(function () {
  'use strict';

  // Same as live-viewer.js. Public by design.
  const RECAPTCHA_SITE_KEY = '6Lc02wouAAAAAODWyLB-gVj-oZqnmZv4uVHlYlqB';
  const PLAY_URL = 'https://play.google.com/store/apps/details?id=com.bft.throttleiq&referrer=utm_source%3Dride';

  const I18N = window.LiveViewerI18n;
  const LANG = I18N ? I18N.pickLanguage(navigator.language) : 'en';
  const MILES = !!I18N && I18N.usesMph(
    navigator.language, Intl.DateTimeFormat().resolvedOptions().timeZone);
  const tr = (en) => (I18N && I18N.STRINGS[en] && I18N.STRINGS[en][LANG]) || en;
  const $ = (id) => document.getElementById(id);

  if (LANG !== 'en') {
    document.documentElement.lang = LANG;
    if (LANG === 'ur') document.documentElement.dir = 'rtl';
    document.querySelectorAll('[data-tr]').forEach((el) => { el.textContent = tr(el.textContent.trim()); });
  }

  // Same shape as parseRideUri in the app's ride_link.dart.
  const match = window.location.pathname.match(/^\/ride\/([A-Za-z0-9_-]{1,128})\/?$/);
  if (!match) { showMissing(); return; }
  const id = match[1];

  // Reached with the app installed when Android didn't hand the link over
  // (some in-app browsers), and always on iPhone.
  $('open').href = /Android/i.test(navigator.userAgent)
    ? 'intent://ride/' + id + '#Intent;scheme=throttleiq;package=com.bft.throttleiq;S.browser_fallback_url=' +
      encodeURIComponent(PLAY_URL) + ';end'
    : 'throttleiq://ride/' + id;
  $('open').hidden = false;

  load().catch((e) => {
    console.error(e);
    showMessage(tr('Could not connect to ThrottleIQ. Please try again later.'), '');
  });

  async function load() {
    const config = await (await fetch('/__/firebase/init.json')).json();
    firebase.initializeApp(config);
    const emulator = ['localhost', '127.0.0.1'].includes(window.location.hostname) &&
      new URLSearchParams(window.location.search).get('emulator') === '1';
    if (emulator) {
      firebase.firestore().useEmulator('127.0.0.1', 8080);
    } else {
      firebase.appCheck().activate(
        new firebase.appCheck.ReCaptchaEnterpriseProvider(RECAPTCHA_SITE_KEY), true);
    }
    const doc = await firebase.firestore().collection('rideLinks').doc(id).get({ source: 'server' });
    if (doc.exists) show(doc.data());
    else showMissing();
  }

  function showMissing() {
    showMessage(tr('Ride not found or removed'), tr('If it was just shared, try again in a few minutes.'));
  }

  function showMessage(title, body) {
    $('messageTitle').textContent = title;
    $('messageBody').textContent = body;
  }

  function show(ride) {
    const num = (v) => (Number.isFinite(v) ? v : 0);
    const perKm = MILES ? 0.621371 : 1;
    $('date').textContent = ride.startTime.toDate().toLocaleDateString(LANG,
      { weekday: 'short', day: 'numeric', month: 'short', year: 'numeric', numberingSystem: 'latn' });
    $('distance').textContent = (num(ride.distanceM) / 1000 * perKm).toFixed(1) + (MILES ? ' mi' : ' km');
    $('speed').textContent = Math.round(num(ride.avgSpeedMs) * 3.6 * perKm) + (MILES ? ' mph' : ' km/h');
    const moving = num(ride.movingSeconds);
    $('time').textContent = duration(moving || num(ride.durationSeconds));
    $('timeLabel').textContent = moving ? tr('Moving time') : tr('Duration');
    $('score').textContent = num(ride.score) + '/100';

    const route = (ride.route || []).map(Number);
    if (route.length >= 4 && route.every(Number.isFinite)) $('line').setAttribute('points', route.join(' '));
    else $('route').style.display = 'none';

    for (const url of ride.photoUrls || []) {
      if (typeof url !== 'string' || !url.startsWith('https://res.cloudinary.com/')) continue;
      const img = document.createElement('img');
      img.className = 'photo';
      img.alt = '';
      img.src = url;
      $('photos').appendChild(img);
    }
    $('message').hidden = true;
    $('ride').hidden = false;
  }

  function duration(seconds) {
    const h = Math.floor(seconds / 3600);
    const m = Math.floor(seconds % 3600 / 60);
    const s = Math.floor(seconds % 60);
    const two = (n) => String(n).padStart(2, '0');
    return h ? h + ':' + two(m) + ':' + two(s) : m + ':' + two(s);
  }
})();
