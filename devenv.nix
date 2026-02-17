{ pkgs, lib, config, ... }:

{
  # Services only - use system Ruby
  services.postgres = {
    enable = true;
    package = pkgs.postgresql_16;
    initialDatabases = [
      { name = "quickpoll_development"; }
      { name = "quickpoll_test"; }
    ];
    listen_addresses = "127.0.0.1";
  };

  services.redis = {
    enable = true;
    port = 6379;
  };

  # Environment variables
  env = {
    DATABASE_URL = "postgresql:///quickpoll_development";
    REDIS_HOST = "localhost";
    REDIS_PORT = toString config.services.redis.port;
    RAILS_ENV = "development";
  };

  # Essential packages
  packages = with pkgs; [
    git
    nodejs_20
    yarn
  ];
}
