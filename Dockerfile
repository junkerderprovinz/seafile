# syntax=docker/dockerfile:1@sha256:572cebbc2b15e6f84c077742952674889cb63cd5e9b80abdffcbe587b6f19183
# The official Seafile image, installable from one Unraid template. The stock
# scripts still run Seafile; rootfs/ adds generated secrets and, on request,
# MariaDB, Redis and the notification server in the same container. /shared keeps
# the stock layout, so existing setups can switch to this image.

FROM seafileltd/notification-server:14.0.13-testing@sha256:603a22449419d53ea33172ccd905ed89970a872382479198073632e21e8df1aa AS notification

FROM seafileltd/seafile-mc:14.0.12-testing@sha256:3ef29b6743c8fda54725e12cbc5cc003d88c6d16e0bd6c937a708ae0f9c49a32

LABEL org.opencontainers.image.title="seafile (Unraid)" \
      org.opencontainers.image.description="The official Seafile server in one container, with generated secrets and optional built-in MariaDB, Redis and notification server" \
      org.opencontainers.image.source="https://github.com/junkerderprovinz/seafile" \
      org.opencontainers.image.licenses="AGPL-3.0-only" \
      org.opencontainers.image.vendor="junkerderprovinz"

LABEL homepage.group="Cloud" \
      homepage.name="Seafile" \
      homepage.icon="https://raw.githubusercontent.com/junkerderprovinz/unraid-apps/main/seafile/icon.png" \
      homepage.description="File sync and share" \
      glance.name="Seafile" \
      glance.icon="https://raw.githubusercontent.com/junkerderprovinz/unraid-apps/main/seafile/icon.png" \
      glance.description="File sync and share"

# Ubuntu tracks security fixes inside the 10.11 and 7.0 series, so the versions
# are left to the archive. The upgrade takes the fixes published since upstream
# built the base image. CI passes a new APT_REFRESH every week, otherwise the
# build cache would serve the first upgrade until a line above it changes.
ARG APT_REFRESH
# hadolint ignore=DL3008
RUN apt-get update \
 && apt-get upgrade -y \
 && apt-get install -y --no-install-recommends mariadb-server redis-server \
 && rm -rf /var/lib/apt/lists/* /var/lib/mysql/*

# The base image carries PyJWT, certifi, pyasn1, Pillow, pillow-heif, Django and pip
# at versions with open advisories, and Seahub ships its own PyJWT, certifi,
# dnspython, oauthlib, soupsieve and Django in thirdpart, so both places are
# replaced. --no-deps keeps pip away from everything else. The apt upgrade above
# can reinstall Ubuntu's EXTERNALLY-MANAGED marker that the base image removed,
# and pip then refuses the system site.
# renovate: datasource=pypi depName=PyJWT
ARG PYJWT_VERSION=2.15.1
# renovate: datasource=pypi depName=certifi
ARG CERTIFI_VERSION=2026.11.20
# renovate: datasource=pypi depName=dnspython
ARG DNSPYTHON_VERSION=2.9.2
# renovate: datasource=pypi depName=pyasn1
ARG PYASN1_VERSION=0.6.5
# renovate: datasource=pypi depName=pip
ARG PIP_VERSION=26.3.1
# renovate: datasource=pypi depName=oauthlib
ARG OAUTHLIB_VERSION=4.0.1
# renovate: datasource=pypi depName=pillow
ARG PILLOW_VERSION=13.0.0
# renovate: datasource=pypi depName=soupsieve
ARG SOUPSIEVE_VERSION=4.1.6
# renovate: datasource=pypi depName=Django
ARG DJANGO_VERSION=5.2.20
# renovate: datasource=pypi depName=pillow-heif
ARG PILLOW_HEIF_VERSION=1.9.0
RUN thirdpart="/opt/seafile/seafile-server-${SEAFILE_VERSION}/seahub/thirdpart" \
 && export PIP_BREAK_SYSTEM_PACKAGES=1 \
 && pip3 install --no-cache-dir --no-deps "pip==${PIP_VERSION}" "PyJWT==${PYJWT_VERSION}" "certifi==${CERTIFI_VERSION}" \
        "pyasn1==${PYASN1_VERSION}" "pillow==${PILLOW_VERSION}" "pillow-heif==${PILLOW_HEIF_VERSION}" \
        "Django==${DJANGO_VERSION}" \
 && rm -rf "$thirdpart"/jwt "$thirdpart"/pyjwt-*.dist-info "$thirdpart"/certifi "$thirdpart"/certifi-*.dist-info \
           "$thirdpart"/dns "$thirdpart"/dnspython-*.dist-info "$thirdpart"/oauthlib "$thirdpart"/oauthlib-*.dist-info \
           "$thirdpart"/soupsieve "$thirdpart"/soupsieve-*.dist-info \
           "$thirdpart"/django "$thirdpart"/django-*.dist-info \
 && pip3 install --no-cache-dir --no-deps --target "$thirdpart" \
        "PyJWT==${PYJWT_VERSION}" "certifi==${CERTIFI_VERSION}" "dnspython==${DNSPYTHON_VERSION}" \
        "oauthlib==${OAUTHLIB_VERSION}" "soupsieve==${SOUPSIEVE_VERSION}" "Django==${DJANGO_VERSION}"

COPY --from=notification /opt/seafile/notification-server /opt/seafile/notification-server
COPY rootfs/ /
COPY print-banner.sh /usr/local/bin/
COPY .github/assets/banner-raw.txt /usr/local/share/banner-raw.txt

# The extra locations go in through an include, so the stock server block stays
# as upstream ships it. The grep stops the build if upstream renames the file or
# moves its first location.
RUN sed -i 's|^    location / {|    include /etc/nginx/seafile.d/*.conf;\n\n&|' /etc/nginx/sites-enabled/seafile.nginx.conf \
 && grep -q 'include /etc/nginx/seafile.d/\*.conf;' /etc/nginx/sites-enabled/seafile.nginx.conf \
 && tr -d '\r' < /usr/local/share/banner-raw.txt > /usr/local/share/banner.txt \
 && rm /usr/local/share/banner-raw.txt \
 && mkdir -p /etc/nginx/seafile.d \
 && chmod +x /etc/my_init.d/00_prepare.sh /etc/my_init.pre_shutdown.d/10_stop_seafile.sh /etc/sv/*/run /usr/local/bin/print-banner.sh /opt/seafile/notification-server

# Seahub imports seahub/local_settings.py if it exists, and that is where the web
# office from the template goes in. The grep stops the build if upstream drops
# the import.
RUN seahub="/opt/seafile/seafile-server-${SEAFILE_VERSION}/seahub/seahub" \
 && grep -q '^    import seahub.local_settings$' "$seahub/settings.py" \
 && mv /usr/local/share/seafile/local_settings.py "$seahub/"

# The stock setup has no fallback for the database names and quits without them.
# Seafile's own logs go to the container log, which is where Unraid users look
# first.
ENV SEAFILE_MYSQL_DB_USER=seafile \
    SEAFILE_MYSQL_DB_CCNET_DB_NAME=ccnet_db \
    SEAFILE_MYSQL_DB_SEAFILE_DB_NAME=seafile_db \
    SEAFILE_MYSQL_DB_SEAHUB_DB_NAME=seahub_db \
    SEAFILE_SERVER_PROTOCOL=http \
    SEAFILE_LOG_TO_STDOUT=true

HEALTHCHECK --interval=30s --timeout=10s --start-period=300s --retries=3 \
    CMD ["curl", "-fsS", "-o", "/dev/null", "http://127.0.0.1/api2/ping/"]
