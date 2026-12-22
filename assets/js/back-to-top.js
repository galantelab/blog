/*
 * "Voltar ao topo": botão no canto inferior direito dos artigos.
 * Aparece quando o leitor já desceu mais de 2 telas e começa a subir;
 * some ao descer de novo ou perto do topo. Artigos curtos (menos de 4 telas)
 * não mostram o botão. O botão está em _layouts/post.html.
 */
(function () {
  var button = document.querySelector('.back-to-top');
  if (!button) return;

  var lastY = window.scrollY;
  var ticking = false;
  var reduceMotion = window.matchMedia('(prefers-reduced-motion: reduce)');

  function setVisible(visible) {
    button.classList.toggle('is-visible', visible);
  }

  function update() {
    var y = window.scrollY;
    var screen = window.innerHeight;
    var longPage = document.documentElement.scrollHeight > 4 * screen;

    if (!longPage || y < 2 * screen) {
      setVisible(false);
    } else if (y < lastY - 4) {
      setVisible(true);   // subindo
    } else if (y > lastY + 4) {
      setVisible(false);  // descendo
    }
    lastY = y;
    ticking = false;
  }

  window.addEventListener('scroll', function () {
    if (!ticking) {
      ticking = true;
      window.requestAnimationFrame(update);
    }
  }, { passive: true });

  button.addEventListener('click', function () {
    window.scrollTo({ top: 0, behavior: reduceMotion.matches ? 'auto' : 'smooth' });
    setVisible(false);
    // Leva o foco do teclado para o título, sem rolar de novo
    var title = document.querySelector('h1.posttitle');
    if (title) {
      title.setAttribute('tabindex', '-1');
      title.focus({ preventScroll: true });
    }
  });

  button.hidden = false;
})();
