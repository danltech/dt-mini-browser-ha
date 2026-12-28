FROM ghcr.io/danltech/dt-mini-browser-server@sha256:bf0c684ca397513ae925a55516ba55b353638567be6f35e053eb397188b9c4f4

USER root
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

# Healthcheck für HTTP und HTTPS
HEALTHCHECK --interval=60s --timeout=10s --start-period=20s --retries=3 \
  CMD python -c "import ssl,urllib.request as u; c=ssl._create_unverified_context(); exec('try: u.urlopen(\'http://127.0.0.1:8086/ping\',timeout=4)\nexcept Exception: u.urlopen(\'https://127.0.0.1:8086/ping\',timeout=4,context=c)')"

ENTRYPOINT ["/entrypoint.sh"]
CMD ["python", "/app/server.py"]
