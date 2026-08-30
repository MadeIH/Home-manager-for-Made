{ config, pkgs, lib, ... }:

{
  
  boot.kernelPackages = lib.mkForce pkgs.linuxPackages_zen;
  boot.kernelParams = [
      
      "mitigations=off"
      "intel-pstate=active"
    ];


  hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;

  powerManagement = {
    enable = true;
    cpuFreqGovernor = "performance";
   
  };

  
   boot.kernel.sysctl = {
     
    "vm.swappiness"=10;
    "vm.vfs_cache_pressure" = 50;

  };

}

