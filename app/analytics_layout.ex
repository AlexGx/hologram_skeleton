defmodule HologramSkeleton.AnalyticsLayout do
  use Hologram.Component

  alias Hologram.UI.Runtime

  def template do
    ~HOLO"""
    <!DOCTYPE html>
    <html lang="en">
      <head>
        <meta charset="utf-8" />
        <title>URL Timing</title>
        <Runtime />
        <script>
          {%raw}
            // queue stub from tracker/src/web-snippet.js
            window.plausible = window.plausible || function () {
              (plausible.q = plausible.q || []).push(arguments);
            };
            plausible.init = plausible.init || function (i) {
              plausible.o = i || {};
            };
            plausible.init();
          {/raw}
        </script>
        <script async src="/assets/mini-plausible.js"></script>
      </head>
      <body>
        <slot />
      </body>
    </html>
    """
  end
end
