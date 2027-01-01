/*
 * Menu e links externos, sem jQuery.
 * - Menu: ganha a classe scroll-on (uma linha fina embaixo, em custom.css)
 *   quando a página desce mais de 10px, e volta a start-style no topo.
 * - Links para outros sites abrem em outra aba.
 */
(function () {
  var header = document.querySelector('.start-header');
  if (header) {
    var update = function () {
      var scrolled = window.scrollY >= 10;
      header.classList.toggle('scroll-on', scrolled);
      header.classList.toggle('start-style', !scrolled);
    };
    window.addEventListener('scroll', update, { passive: true });
    update();
  }

  Array.prototype.forEach.call(document.links, function (link) {
    if (link.hostname !== window.location.hostname) link.target = '_blank';
  });
})();
