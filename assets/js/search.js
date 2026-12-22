/*
 * Busca do blog. Tudo acontece no navegador: o termo digitado não é enviado a
 * nenhum servidor (por isso ele vai no endereço depois de "#", e não de "?").
 */
(function () {
  'use strict';

  // Campos do topo: só levam o termo para a página de busca
  document.querySelectorAll('.header-search, .search-panel-form').forEach(function (header) {
    header.addEventListener('submit', function (event) {
      event.preventDefault();
      var term = header.querySelector('input').value.trim();
      location.href = header.action + (term ? '#' + encodeURIComponent(term) : '');
    });
  });

  // Telas pequenas: a lupa abre e fecha o campo abaixo do menu.
  // Na página de busca, ela leva ao campo que já existe ali.
  var icon = document.querySelector('.header-search-icon');
  var panel = document.getElementById('search-panel');
  var menu = document.getElementById('navbarResponsive');
  var toggler = document.querySelector('.navbar-toggler');

  function togglePanel(open) {
    panel.hidden = !open;
    icon.setAttribute('aria-expanded', String(open));
    if (open) panel.querySelector('input').focus();
  }

  icon.setAttribute('role', 'button');
  icon.addEventListener('click', function (event) {
    event.preventDefault();
    if (menu.classList.contains('show')) toggler.click();
    if (panel) {
      togglePanel(panel.hidden);
    } else {
      window.scrollTo(0, 0);
      document.getElementById('search-input').focus({ preventScroll: true });
    }
  });
  icon.addEventListener('keydown', function (event) {
    if (event.key === ' ') {
      event.preventDefault();
      icon.click();
    }
  });

  if (panel) {
    icon.setAttribute('aria-controls', 'search-panel');
    icon.setAttribute('aria-expanded', 'false');
    toggler.addEventListener('click', function () {
      if (!panel.hidden) togglePanel(false);
    });
    document.addEventListener('keydown', function (event) {
      if (event.key === 'Escape' && !panel.hidden) {
        togglePanel(false);
        icon.focus();
      }
    });
  }

  // Daqui em diante, só a página de busca
  var form = document.querySelector('.search-form');
  if (!form) return;
  var input = form.querySelector('input');
  var list = document.getElementById('search-results');
  var status = document.getElementById('search-status');

  var STOPWORDS = ' a o as os e é de da do das dos em no na nos nas um uma que quem qual quais como para por com ao se são foi ser sobre ';
  var index = null;

  // Minúsculas, sem acento e sem pontuação, mantendo o mesmo tamanho do texto
  function fold(text) {
    return Array.prototype.map.call(text, function (c) {
      var base = c.normalize('NFD').charAt(0).toLowerCase();
      return /^[\p{L}\p{N}]$/u.test(base) ? base : ' ';
    }).join('');
  }

  // Cada palavra vale também no plural/singular simples: "genes" encontra "gene"
  function parse(query) {
    var words = query.normalize('NFC').toLowerCase().split(/\s+/).filter(Boolean);
    var useful = words.filter(function (w) {
      return STOPWORDS.indexOf(' ' + w.replace(/[?!.,;:]/g, '') + ' ') < 0;
    });
    return (useful.length ? useful : words).map(function (w) {
      w = fold(w).replace(/ +/g, ' ').trim();
      return w.length > 3 ? w.replace(/s$/, '') : w;
    }).filter(Boolean);
  }

  // Procura no início das palavras. "text" já começa com um espaço.
  function find(text, term, from) {
    return text.indexOf(' ' + term, from || 0);
  }

  function prepare(post) {
    post.texto = ' ' + post.texto.normalize('NFC');
    post.body = fold(post.texto);
    post.fields = [
      [' ' + fold(post.titulo.normalize('NFC')), 10],
      [' ' + fold(post.topics.join(' | ').normalize('NFC')), 5],
      [' ' + fold(post.author.normalize('NFC')), 5],
      [post.body, 1]
    ];
    return post;
  }

  // Todas as palavras precisam aparecer; título e temas contam mais
  function score(post, terms) {
    var total = 0;
    for (var i = 0; i < terms.length; i++) {
      var points = 0;
      post.fields.forEach(function (field) {
        if (find(field[0], terms[i]) >= 0) points += field[1];
      });
      if (!points) return 0;
      total += points;
    }
    return total;
  }

  function snippet(post, terms) {
    var p = document.createElement('p');
    var first = -1;
    terms.forEach(function (term) {
      var at = find(post.body, term);
      if (at >= 0 && (first < 0 || at < first)) first = at;
    });
    var start = first > 70 ? post.texto.indexOf(' ', first - 70) : 0;
    var end = post.texto.indexOf(' ', start + 190);
    if (end < 0) end = post.texto.length;

    if (start > 0) p.append('…');
    var pos = start;
    while (pos < end) {
      var next = -1, size = 0;
      terms.forEach(function (term) {
        var at = find(post.body, term, pos);
        if (at >= 0 && at + 1 + term.length <= end && (next < 0 || at < next || (at === next && term.length > size))) {
          next = at;
          size = term.length;
        }
      });
      if (next < 0) break;
      var mark = document.createElement('mark');
      mark.textContent = post.texto.slice(next + 1, next + 1 + size);
      p.append(post.texto.slice(pos, next + 1), mark);
      pos = next + 1 + size;
    }
    p.append(post.texto.slice(pos, end));
    if (end < post.texto.length) p.append('…');
    return p;
  }

  function render() {
    if (!index) return;
    var terms = parse(input.value);
    list.textContent = '';
    if (!terms.length) {
      status.textContent = '';
      return;
    }

    var found = index.map(function (post) {
      return { post: post, score: score(post, terms) };
    }).filter(function (r) {
      return r.score > 0;
    }).sort(function (a, b) {
      return b.score - a.score;
    });

    found.forEach(function (r) {
      var item = document.createElement('li');
      var title = document.createElement('h2');
      var link = document.createElement('a');
      var meta = document.createElement('p');
      title.className = 'h4 serif-font card-title';
      link.href = r.post.url;
      link.textContent = r.post.titulo;
      meta.className = 'post-meta';
      meta.textContent = r.post.author + ' · ' + r.post.topics.join(', ');
      title.append(link);
      item.append(title, snippet(r.post, terms), meta);
      list.append(item);
    });

    status.textContent = found.length === 0
      ? 'Nenhum artigo encontrado. Tente uma palavra mais simples ou veja os temas abaixo.'
      : found.length === 1 ? '1 artigo encontrado' : found.length + ' artigos encontrados';
  }

  function fromAddress() {
    try {
      input.value = decodeURIComponent(location.hash.slice(1));
    } catch (e) {
      input.value = '';
    }
    render();
  }

  // Guarda o termo no endereço, para voltar de um artigo aos mesmos resultados
  function update() {
    var term = input.value.trim();
    history.replaceState(null, '', location.pathname + (term ? '#' + encodeURIComponent(term) : ''));
    render();
  }

  input.addEventListener('input', update);
  form.addEventListener('submit', function (event) {
    event.preventDefault();
    update();
  });
  window.addEventListener('hashchange', fromAddress);

  fromAddress();
  if (!input.value) input.focus();
  status.textContent = 'Carregando…';

  fetch(form.dataset.index).then(function (response) {
    if (!response.ok) throw new Error(response.status);
    return response.json();
  }).then(function (posts) {
    index = posts.map(prepare);
    render();
  }).catch(function () {
    status.textContent = 'Não foi possível carregar a busca. Recarregue a página ou veja os temas abaixo.';
  });
})();
