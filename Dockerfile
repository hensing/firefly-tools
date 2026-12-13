# Firefly III helper scripts (standard library only) on a plain Python image.
# The base image is pinned by tag and digest; Dependabot moves both.
FROM python:3.15.2-alpine@sha256:5958ff510401d845cd39ae2c4a56503425026b4a9b344d86df5454918adbee79

# the two CSV import scripts are bash and upload with curl; pip goes: the
# scripts are standard library only, and its vendored packages (msgpack, ...)
# are what the image scan flags
RUN apk add --no-cache bash curl \
    && python -m pip uninstall --yes --root-user-action=ignore pip

WORKDIR /app
ENV PATH="/app:${PATH}"
COPY ff_postprocess.py ff_rules.py ff_subscriptions.py ./
COPY import_amex.sh import_mm.sh import_config_AMEX.json import_config_MM.json entrypoint.sh ./
COPY samples ./samples

# nobody: the scripts only talk to the Firefly API and read mounted files
USER 65534:65534

ENTRYPOINT ["/app/entrypoint.sh"]
