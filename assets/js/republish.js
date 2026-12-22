// "Republicar": copia o artigo da página, com o crédito e a licença.
// Nada é enviado a outros sites: o texto é montado aqui e vai para a área de transferência.
(function () {
  var box = document.querySelector('.republish-box');
  var article = document.querySelector('.article-post');
  if (!box || !article) return;
  var info = box.dataset;
  var status = document.getElementById('republish-status');
  var manual = document.getElementById('republish-manual');

  function esc(text) {
    var span = document.createElement('span');
    span.textContent = text;
    return span.innerHTML;
  }

  // Cópia limpa do artigo: endereços completos e sem classes do blog
  function articleCopy() {
    var clone = article.cloneNode(true);
    clone.querySelectorAll('script, noscript, style, .clearfix, .end-mark').forEach(function (el) { el.remove(); });
    // Comentários internos do blog (ex.: <!-- referencias -->)
    var walker = document.createTreeWalker(clone, NodeFilter.SHOW_COMMENT), comments = [];
    while (walker.nextNode()) comments.push(walker.currentNode);
    comments.forEach(function (c) { c.remove(); });
    clone.querySelectorAll('img').forEach(function (img) {
      img.setAttribute('src', new URL(img.getAttribute('src'), location.href).href);
      img.removeAttribute('loading');
    });
    clone.querySelectorAll('a[href]').forEach(function (a) {
      var href = a.getAttribute('href');
      a.setAttribute('href', href.charAt(0) === '#' ? info.url + href : new URL(href, location.href).href);
    });
    clone.querySelectorAll('[class]').forEach(function (el) { el.removeAttribute('class'); });
    clone.querySelectorAll('h1, h2, h3, h4, h5, h6').forEach(function (el) { el.removeAttribute('id'); });
    return clone;
  }

  function credit() {
    return 'Este artigo foi publicado originalmente no blog <a href="' + info.siteUrl + '">' + esc(info.site) +
      '</a>, em ' + esc(info.date) + ': <a href="' + info.url + '">' + esc(info.title) + '</a>. ' +
      'Republicado sob a licença <a href="https://creativecommons.org/licenses/by/4.0/deed.pt_BR">Creative Commons Atribuição 4.0 (CC BY 4.0)</a>. ' +
      'As figuras mantêm os créditos indicados nas legendas; as de outras fontes têm a licença indicada ali.';
  }

  function buildHtml() {
    var cover = document.querySelector('.featured-image');
    var html = '<h1>' + esc(info.title) + '</h1>\n<p><em>Por ' + esc(info.author) + '</em></p>\n';
    if (cover) html += '<p><img src="' + cover.src + '" alt="' + esc(cover.alt).replace(/"/g, '&quot;') + '"></p>\n';
    // Crédito da capa, com links completos
    var coverCredit = document.querySelector('.cover-credit');
    if (cover && coverCredit) {
      var creditCopy = coverCredit.cloneNode(true);
      creditCopy.querySelectorAll('a[href]').forEach(function (a) { a.setAttribute('href', new URL(a.getAttribute('href'), location.href).href); });
      html += '<p><em>' + creditCopy.innerHTML.trim() + '</em></p>\n';
    }
    html += articleCopy().innerHTML.trim() + '\n<hr>\n<p><em>' + credit() + '</em></p>\n';
    return html;
  }

  // Versão em texto simples, para e-mails e editores sem formatação
  function toText(node) {
    var out = '';
    node.childNodes.forEach(function (child) {
      if (child.nodeType === 3) { out += child.textContent.replace(/\s+/g, ' '); return; }
      if (child.nodeType !== 1) return;
      var tag = child.tagName.toLowerCase();
      var inner = function () { return toText(child).trim(); };
      if (/^h[1-6]$/.test(tag)) out += '\n\n' + inner().toUpperCase() + '\n\n';
      else if (tag === 'p' || tag === 'figure' || tag === 'blockquote' || tag === 'figcaption') out += '\n\n' + inner() + '\n\n';
      else if (tag === 'br') out += '\n';
      else if (tag === 'hr') out += '\n\n---\n\n';
      else if (tag === 'li') out += '\n- ' + inner();
      else if (tag === 'ul' || tag === 'ol') out += '\n' + toText(child) + '\n\n';
      else if (tag === 'tr') out += '\n' + Array.prototype.map.call(child.children, function (c) { return toText(c).trim(); }).join(' | ');
      else if (tag === 'img') out += '\n[Imagem: ' + (child.getAttribute('alt') || '') + ' ' + child.getAttribute('src') + ']\n';
      else if (tag === 'a') {
        var text = inner(), href = child.getAttribute('href');
        out += (href.indexOf(info.url + '#') === 0 || text === href) ? text : text + ' (' + href + ')';
      } else out += toText(child);
    });
    return out;
  }

  function buildText(html) {
    var div = document.createElement('div');
    div.innerHTML = html;
    return toText(div).replace(/[ \t]+\n/g, '\n').replace(/\n /g, '\n').replace(/\n{3,}/g, '\n\n').trim() + '\n';
  }

  function showManual(text) {
    manual.value = text;
    manual.hidden = false;
    manual.select();
    status.textContent = 'Não foi possível copiar automaticamente. O artigo está selecionado abaixo: copie com Ctrl+C.';
  }

  function done(message) {
    manual.hidden = true;
    status.textContent = message;
  }

  document.getElementById('republish-copy').addEventListener('click', function () {
    var html = buildHtml(), text = buildText(html);
    if (navigator.clipboard && window.ClipboardItem) {
      navigator.clipboard.write([new ClipboardItem({
        'text/html': new Blob([html], { type: 'text/html' }),
        'text/plain': new Blob([text], { type: 'text/plain' })
      })]).then(function () { done('Artigo copiado! Cole no seu editor.'); }, function () { showManual(text); });
    } else if (navigator.clipboard) {
      navigator.clipboard.writeText(text).then(function () { done('Artigo copiado (texto simples).'); }, function () { showManual(text); });
    } else {
      showManual(text);
    }
  });

  document.getElementById('republish-copy-html').addEventListener('click', function () {
    var html = buildHtml();
    if (!navigator.clipboard) { showManual(html); return; }
    navigator.clipboard.writeText(html).then(function () { done('Código HTML copiado!'); }, function () { showManual(html); });
  });
})();
