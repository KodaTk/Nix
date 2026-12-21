{
  zramSwap = {
    enable = true;
    memoryPercent = 50;
    priority = 100;
  };

  swapDevices = [
    {
      device = "/swap/swapfile";
      size = 16 * 1024; # 16 GiB in MiB
      priority = 10;
    }
  ];
}
