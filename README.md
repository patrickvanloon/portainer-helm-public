# Portainer Helm Charts

Curated public Helm charts for Kubernetes deployments managed through Portainer.

## Available charts

- media-arr: Media management applications with dedicated Traefik ingress.

## Security

Charts contain generic configuration only.

Environment-specific values, including internal DNS names,
IP addresses, credentials, and infrastructure settings,
must be supplied separately during deployment.

Never commit:
- Passwords or API tokens
- Kubernetes kubeconfig files
- Private keys or certificates
- Environment-specific values files
- Secrets or credential files

## Publishing

GitHub Actions validates, packages, and publishes the charts
through GitHub Pages.

## Installation

Add this Helm repository to Portainer:

https://patrickvanloon.github.io/portainer-helm-public/

Then select the desired chart and provide your own deployment values.
