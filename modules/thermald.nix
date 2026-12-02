
{ config, pkgs, lib, ... }:
{

services.power-profiles-daemon.enable = false;
services.thermald.enable = true;

}
