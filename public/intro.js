(() => {
  const intro = document.getElementById('cinematicIntro');
  if (!intro) return;
  let seen = false;
  try { seen = sessionStorage.getItem('excitement_intro_seen') === '1'; } catch (_) {}
  if (seen) { intro.hidden = true; return; }
  document.body.classList.add('intro-active');
  const finish = () => {
    if (intro.classList.contains('is-leaving')) return;
    try { sessionStorage.setItem('excitement_intro_seen', '1'); } catch (_) {}
    intro.classList.add('is-leaving');
    document.body.classList.remove('intro-active');
    window.setTimeout(() => { intro.hidden = true; }, 900);
  };
  intro.querySelectorAll('[data-intro-enter]').forEach(button => button.addEventListener('click', finish));
  document.addEventListener('keydown', event => {
    if (event.key === 'Escape' && !intro.hidden) finish();
  });
})();
