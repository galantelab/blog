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
  var pager = document.createElement('nav');
  pager.className = 'pagination-nav';
  pager.setAttribute('aria-label', 'Páginas de resultados');
  pager.hidden = true;
  list.after(pager);

  var STOPWORDS = ' a o as os e é de da do das dos em no na nos nas um uma que quem qual quais como para por com ao se são foi ser sobre ';
  // Resultados por página e endereço das páginas seguintes: os mesmos da
  // paginação do blog (pagination, em _config.yml), que search.html repassa
  var PER_PAGE = parseInt(form.dataset.perPage, 10) || 12;
  var PAGE_PATH = form.dataset.pagePath || '/pagina/:num/';
  var PAGE_MATCH = new RegExp('^(.*)' + PAGE_PATH.replace(/[.*+?^${}()|[\]\\]/g, '\\$&').replace(':num', '(\\d+)') + '$');
  var index = null;
  var page = 1;

  // Minúsculas, sem acento e sem pontuação, mantendo o mesmo tamanho do texto
  function fold(text) {
    return Array.prototype.map.call(text, function (c) {
      var base = c.normalize('NFD').charAt(0).toLowerCase();
      return /^[\p{L}\p{N}]$/u.test(base) ? base : ' ';
    }).join('');
  }

  // Cada palavra vale também no plural/singular simples: "genes" encontra "gene".
  // Palavras como "a", "de" e "para" e letras soltas ficam de fora: sozinhas,
  // encontrariam todos os artigos.
  function parse(query) {
    var words = query.normalize('NFC').toLowerCase().split(/\s+/).filter(function (w) {
      return w && STOPWORDS.indexOf(' ' + w.replace(/[?!.,;:]/g, '') + ' ') < 0;
    });
    return words.map(function (w) {
      w = fold(w).replace(/ +/g, ' ').trim();
      return w.length > 3 ? w.replace(/s$/, '') : w;
    }).filter(function (w) {
      return w.length > 1;
    });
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

  // Paginação como a de _includes/pagination.html: « 1 2 3 », e com mais de
  // 7 páginas a primeira, a última e as vizinhas da atual, com "…" entre elas
  function pageLink(n, text, label, rel) {
    var item = document.createElement('li');
    var link = document.createElement('a');
    link.className = 'pagination-link';
    link.href = address(input.value.trim(), n);
    link.textContent = text;
    link.setAttribute('aria-label', label);
    if (rel) link.rel = rel;
    item.append(link);
    return item;
  }

  function renderPager(total) {
    pager.textContent = '';
    pager.hidden = total < 2;
    if (total < 2) return;
    var ul = document.createElement('ul');
    ul.className = 'pagination-list';
    if (page > 1) ul.append(pageLink(page - 1, '«', 'Página anterior', 'prev'));
    var gap = false;
    for (var n = 1; n <= total; n++) {
      if (total <= 7 || n === 1 || n === total || Math.abs(n - page) <= 1) {
        gap = false;
        if (n === page) {
          var item = document.createElement('li');
          var current = document.createElement('span');
          current.className = 'pagination-link is-current';
          current.setAttribute('aria-current', 'page');
          current.textContent = n;
          item.append(current);
          ul.append(item);
        } else {
          ul.append(pageLink(n, String(n), 'Página ' + n));
        }
      } else if (!gap) {
        gap = true;
        var dots = document.createElement('li');
        dots.innerHTML = '<span class="pagination-gap" aria-hidden="true">…</span>';
        ul.append(dots);
      }
    }
    if (page < total) ul.append(pageLink(page + 1, '»', 'Próxima página', 'next'));
    pager.append(ul);
  }

  function render() {
    if (!index) return;
    var terms = parse(input.value);
    list.textContent = '';
    renderPager(0);
    if (!terms.length) {
      status.textContent = input.value.trim()
        ? 'Digite uma palavra mais específica: palavras como “a”, “de” e “para” não entram na busca.'
        : '';
      return;
    }

    var found = index.map(function (post) {
      return { post: post, score: score(post, terms) };
    }).filter(function (r) {
      return r.score > 0;
    }).sort(function (a, b) {
      return b.score - a.score;
    });

    var pages = Math.ceil(found.length / PER_PAGE) || 1;
    page = Math.min(page, pages);
    list.start = (page - 1) * PER_PAGE + 1;

    found.slice((page - 1) * PER_PAGE, page * PER_PAGE).forEach(function (r) {
      var item = document.createElement('li');
      var title = document.createElement('h2');
      var link = document.createElement('a');
      var meta = document.createElement('p');
      title.className = 'h4 card-title';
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
      : found.length === 1 ? '1 artigo encontrado'
      : found.length + ' artigos encontrados' + (pages > 1 ? ' · página ' + page + ' de ' + pages : '');
    renderPager(pages);
  }

  // Endereço da busca: o termo depois de "#" e, da página 2 em diante, a página
  // como no resto do blog (/busca/#chumbo/pagina/2/). Uma barra digitada no
  // termo vira %2F, então não se confunde com as do endereço da página.
  function address(term, n) {
    if (!term) return location.pathname;
    return location.pathname + '#' + encodeURIComponent(term) + (n > 1 ? PAGE_PATH.replace(':num', n) : '');
  }

  function fromAddress() {
    var hash = location.hash.slice(1);
    var match = hash.match(PAGE_MATCH);
    page = match ? Math.max(1, parseInt(match[2], 10)) : 1;
    try {
      input.value = decodeURIComponent(match ? match[1] : hash);
    } catch (e) {
      input.value = '';
    }
    render();
  }

  // Guarda o termo no endereço, para voltar de um artigo aos mesmos resultados.
  // Um termo novo começa na página 1.
  function update() {
    page = 1;
    history.replaceState(null, '', address(input.value.trim(), 1));
    render();
  }

  // Ao trocar de página, volta ao começo dos resultados
  pager.addEventListener('click', function (event) {
    if (event.target.closest('a')) status.scrollIntoView();
  });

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
