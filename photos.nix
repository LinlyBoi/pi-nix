{ config, lib, pkgs, ... }:

{
  services.immich = {
    enable = true;
    port = 2283;
    package = pkgs.unstable.immich;

    settings.logging = {
      enabled = true;
      level = "warn";
    };
    mediaLocation = "/var/lib/immich";
  };
  services.redis.servers.immich.logLevel = "warning";

  services.caddy.virtualHosts."http://photos.pi" = {
    extraConfig = ''
      tls internal
      reverse_proxy http://[::1]:${toString config.services.immich.port}
      request_body {
          max_size 2000MB
      }
    '';
  };
  services.caddy.virtualHosts."https://photos.pi" = {
    extraConfig = ''
      tls internal
      reverse_proxy http://[::1]:${toString config.services.immich.port}
      request_body {
          max_size 2000MB
      }

    '';
  };
}
