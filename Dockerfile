# 10BitWorks overlay on the stock Wiki.js image.
# Base is pinned so the file overlay below is always paired with the version it was
# written against. To upgrade: bump the tag, then diff overrides/page.js against the
# new upstream /wiki/server/graph/resolvers/page.js and re-apply only the 10BitWorks
# block. Details: wiki.10bitworks.org/app-services/self-hosted/wiki (members).
FROM requarks/wiki:2.5.317

# pages.tree passes only path + locale to the access check, so TAG-based page rules
# never match in the navigation tree and tag-allowed pages vanish from the guest
# sidebar. The overlay attaches each page's tags before the check (2026-12-03).
COPY --chown=1000:1000 overrides/page.js /wiki/server/graph/resolvers/page.js
