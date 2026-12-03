# 10BitWorks overlay on the stock Wiki.js image (floating 2.x tag, per Connor 2026-12-03).
#
# overrides/page.js is the upstream resolver for the version it was written against
# (2.5.317) plus the "10BitWorks patch" block. overrides/page.js.upstream is the
# untouched upstream copy from that same version: the build compares it with the
# file actually present in the base image and prints a loud warning when upstream has
# moved, so the overlay is never silently applied over a changed file.
# Details: wiki.10bitworks.org/app-services/self-hosted/wiki (members).
FROM requarks/wiki:2

COPY --chown=1000:1000 overrides/page.js.upstream /tmp/page.js.upstream
RUN if ! diff -q /wiki/server/graph/resolvers/page.js /tmp/page.js.upstream >/dev/null; then \
      echo; echo "!!! WARNING: upstream page.js differs from the version the 10BitWorks overlay was written against."; \
      echo "!!! Re-diff overrides/page.js against the new /wiki/server/graph/resolvers/page.js and re-apply only the 10BitWorks patch block."; echo; \
    fi && rm -f /tmp/page.js.upstream

# pages.tree passes only path + locale to the access check, so TAG-based page rules
# never match in the navigation tree and tag-allowed pages vanish from the guest
# sidebar. The overlay attaches each page's tags before the check (2026-12-03).
COPY --chown=1000:1000 overrides/page.js /wiki/server/graph/resolvers/page.js
