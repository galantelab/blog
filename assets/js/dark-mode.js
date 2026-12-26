/*
 * Botão de modo claro/escuro. Sem escolha do leitor, o blog segue o aparelho.
 * A escolha fica só no navegador (localStorage), sem cookies.
 */
(function () {
  'use strict';

  var button = document.getElementById('theme-toggle');
  if (!button) return;
  var root = document.documentElement;
  var label = button.querySelector('span');
  var system = window.matchMedia('(prefers-color-scheme: dark)');

  function apply(theme) {
    root.setAttribute('data-theme', theme);
    label.textContent = theme === 'dark' ? 'Modo claro' : 'Modo escuro';
    button.title = label.textContent;
  }

  function saved() {
    try {
      return localStorage.getItem('theme');
    } catch (e) {
      return null;
    }
  }

  button.addEventListener('click', function () {
    var theme = root.getAttribute('data-theme') === 'dark' ? 'light' : 'dark';
    try {
      localStorage.setItem('theme', theme);
    } catch (e) { /* navegação sem armazenamento: vale só nesta página */ }
    apply(theme);
  });

  system.addEventListener('change', function () {
    if (!saved()) apply(system.matches ? 'dark' : 'light');
  });

  apply(root.getAttribute('data-theme') || 'light');
  button.hidden = false;
})();
