{ pkgs, ... }:

let
  publicKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIF3sbmrnKRMamSeRvAw5QjL6oBK5KcJ8boF11WrweZCs 0xf4z@protonmail.com";

  allowedSigners = pkgs.writeText "allowed_signers" ''
    0xf4z@protonmail.com ${publicKey}
  '';
in
{
  programs.git = {
    enable = true;

    signing = {
      key = publicKey;
      signByDefault = true;
    };

    settings = {
      user.name = "0xf4z";
      user.email = "0xf4z@protonmail.com";

      aliases = {
        update-source = "!git switch source && git fetch upstream && git merge --ff-only upstream/main && git push origin source";
      };
      init.defaultBranch = "main";
      gpg.format = "ssh";
      gpg.ssh.allowedSignersFile = "${allowedSigners}";
    };
  };
}
