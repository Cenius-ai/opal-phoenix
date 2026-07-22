// Opal — LiveView client

// Hooks
var Hooks = {};

Hooks.FlashAutoHide = {
  mounted: function() {
    var el = this.el;
    setTimeout(function() {
      el.style.transition = 'opacity 300ms ease';
      el.style.opacity = '0';
      setTimeout(function() { el.remove(); }, 300);
    }, 3500);
  }
};

// Initialize LiveView
var csrfToken = document.querySelector("meta[name='csrf-token']").getAttribute("content");
var liveSocket = new LiveView.LiveSocket("/live", Phoenix.Socket, {
  hooks: Hooks,
  params: { _csrf_token: csrfToken }
});
liveSocket.connect();

// Listen for server-pushed theme updates (from settings page toggle)
window.addEventListener('phx:update-theme', function(e) {
  var theme = e.detail.theme;
  applyTheme(theme);
});

function applyTheme(theme) {
  if (theme === 'dark') {
    document.documentElement.className = 'dark';
  } else {
    document.documentElement.className = '';
  }
  localStorage.setItem('opal-theme', theme);
}

// Listen for system preference changes (when no stored override exists)
if (window.matchMedia) {
  var mq = window.matchMedia('(prefers-color-scheme: dark)');
  mq.addEventListener('change', function(e) {
    if (!localStorage.getItem('opal-theme')) {
      document.documentElement.className = e.matches ? 'dark' : '';
    }
  });
}
