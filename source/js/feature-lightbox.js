// Features page: click a screenshot to see it large. Click anywhere or press Escape to close.
(function () {
  var overlay = document.createElement('div');
  overlay.className = 'feature-lightbox';
  overlay.setAttribute('role', 'dialog');
  overlay.setAttribute('aria-modal', 'true');
  var big = document.createElement('img');
  overlay.appendChild(big);
  document.body.appendChild(overlay);

  var opener = null;
  function open(img) {
    opener = img;
    big.src = img.currentSrc || img.src;
    big.alt = img.alt;
    overlay.classList.add('open');
    overlay.focus();
  }
  function close() {
    overlay.classList.remove('open');
    big.removeAttribute('src');
    if (opener) { opener.focus(); opener = null; }
  }
  overlay.tabIndex = -1;
  overlay.addEventListener('click', close);
  document.addEventListener('keydown', function (e) {
    if (e.key === 'Escape' && overlay.classList.contains('open')) { close(); }
  });

  var imgs = document.querySelectorAll('.feature-block img');
  Array.prototype.forEach.call(imgs, function (img) {
    img.classList.add('zoomable');
    img.tabIndex = 0;
    img.setAttribute('role', 'button');
    img.addEventListener('click', function () { open(img); });
    img.addEventListener('keydown', function (e) {
      if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); open(img); }
    });
  });
})();
