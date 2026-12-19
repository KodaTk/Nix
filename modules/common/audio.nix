
{ ... }:

{
  # Realtime scheduling for lower audio latency
  security.rtkit.enable = true;

  # Modern Linux audio
  services.pipewire = {
    enable = true;

    # ALSA compatibility
    alsa.enable = true;
    alsa.support32Bit = true;

    # PulseAudio compatibility
    pulse.enable = true;

    # JACK compatibility (useful for audio production)
    jack.enable = true;
  };
}
