(function () {
  // Based on tracker/src/track.js
  function track(eventName, options) {
    var payload = {
      n: eventName,
      u: location.href
    };

    if (options && options.props) {
      payload.p = options.props;
    }

    console.log("[Plausible]", payload);
  }

  // Based on tracker/src/autocapture.js
  function initAutocapture(track) {
    var lastPage;

    function page(isSPANavigation) {
      if (isSPANavigation && lastPage === location.pathname) return;
      lastPage = location.pathname;
      track("pageview");
    }

    var onSPANavigation = function () {
      page(true);
    };

    var his = window.history;
    if (his.pushState) {
      var originalPushState = his["pushState"];
      his.pushState = function () {
        originalPushState.apply(this, arguments);
        onSPANavigation();
      };
      window.addEventListener("popstate", onSPANavigation);
    }

    page();
  }

  // Based on tracker/src/plausible.js
  function init() {
    if (window.plausible && window.plausible.l) return;

    initAutocapture(track);

    var queue = (window.plausible && window.plausible.q) || [];
    for (var i = 0; i < queue.length; i++) {
      track.apply(this, queue[i]);
    }

    window.plausible = track;
    window.plausible.init = init;
    window.plausible.l = true;
  }

  window.plausible = window.plausible || {};
  if (window.plausible.o) {
    init(window.plausible.o);
  }
  window.plausible.init = init;
})();