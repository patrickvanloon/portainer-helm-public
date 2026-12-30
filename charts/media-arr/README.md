# media-arr 1.0.0

**One self-contained Helm release** with eight media apps and dedicated Traefik v3.7.19 controller. Due to unavailable upstream Helm dependency packaging in the build environment, the Traefik component uses its official image with locally templated Kubernetes Deployment/Service/RBAC instead of the official Traefik Helm subchart. No runtime dependency download is required.

## Deploy
- Create/select namespace `media-arr` in Portainer and install `media-arr-1.0.0.tgz` as Helm release `media-arr`.
- The chart creates cluster-scoped NFS PVs and an IngressClass, so the installer requires corresponding Kubernetes permissions.
- Ensure DNS A records for all eight `<app>.example.com` names resolve to `192.0.2.203` in OPNsense. Verify IP not allocated elsewhere.
- Confirm cert-manager `CHANGE-ME-CLUSTER-ISSUER` can issue `*.example.com` via DNS-01. HTTPS may not work until the certificate is Ready.
- `longhorn` config PVCs (2Gi each) are retained with `helm.sh/resource-policy: keep`. Back up configs separately. Retained PV/PVC/IngressClass objects may require manual cleanup on uninstall.
- Unraid NFS server `nfs.example.com`; shares `/mnt/user/media_cache` and `/mnt/user/media_storage`. Ensure directories `downloads/`, `tv/`, `movies/`, `music/` exist. Sonarr root library is `/tv/series`; recordings remain `/tv/recordings`.
- The dedicated Traefik watches only `media-arr` and `traefik-media` class. Existing Traefik is unchanged.
- Web apps: prowlarr, sonarr, radarr, lidarr, bazarr, qbittorrent, sabnzbd, jellyseerr at `https://<app>.example.com`.
- qBittorrent TCP/UDP 6881 is ClusterIP-only; it is NOT exposed externally. Configure an appropriate service separately if inbound torrent peers are required.
- Separate NFS shares prevent hardlinks/atomic renames between downloads and libraries.
- Web interfaces are not automatically authenticated by Traefik. Configure app authentication and LAN/VPN firewall rules.

## Validation limitation
The chart was generated without the `helm` binary, so `helm lint` and `helm template` have not been run. Validate with `helm lint` and `helm template` before installing. Check Traefik image and PodSecurity compatibility on your cluster.
