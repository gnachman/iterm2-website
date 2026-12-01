// Docks the pinned nav onto the content card. Foundation pins the nav to
// the top of the window on scroll; as the card then slides under it, the
// nav's bottom corners straighten in step, becoming square once the card
// has gone one corner radius past the nav's bottom edge. The top corners
// keep their radius throughout.
(function () {
  "use strict";
  var nav, card;

  function update() {
    // Read the radius each time: the small-screen layout sets it to 0.
    var radius = parseFloat(getComputedStyle(nav).borderTopLeftRadius) || 0;
    var overlap = nav.getBoundingClientRect().bottom - card.getBoundingClientRect().top;
    var bottom = Math.max(0, Math.min(radius, radius - overlap)) + "px";
    nav.style.borderBottomLeftRadius = bottom;
    nav.style.borderBottomRightRadius = bottom;
    nav.classList.toggle("docked", overlap > 0);
  }

  document.addEventListener("DOMContentLoaded", function () {
    nav = document.querySelector(".contain-to-grid .top-bar");
    card = document.querySelector(".main.panel") || document.querySelector(".panel");
    if (!nav || !card) {
      return;
    }
    window.addEventListener("scroll", update, { passive: true });
    window.addEventListener("resize", update);
    update();
  });
})();
