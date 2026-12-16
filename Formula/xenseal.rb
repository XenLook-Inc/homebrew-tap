# Copyright (c) 2026 XenLook. Licensed under MIT OR Apache-2.0.
class Xenseal < Formula
  desc "Post-quantum file signatures (RFC 10073 ML-DSA-65 + Ed25519)"
  homepage "https://github.com/XenLook-Inc/xenseal"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/XenLook-Inc/xenseal/releases/download/v0.1.0/xenseal-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "1f3618302593155e4fa41b7db92c389a5702a02e5bf23fc786bf436b90cfa273"
    end
    on_intel do
      url "https://github.com/XenLook-Inc/xenseal/releases/download/v0.1.0/xenseal-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "db035ffd5f9f5e0fddbb05b65c27d1d9d463cfd605bc4b7537a76f5201154990"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/XenLook-Inc/xenseal/releases/download/v0.1.0/xenseal-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b7a43fd0c0d79cd566c3022a0471e2a41112bf2888f3e17a33090e7a41283a20"
    end
    on_intel do
      url "https://github.com/XenLook-Inc/xenseal/releases/download/v0.1.0/xenseal-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cf11d8779d4baf401cbf19a7c056bc75d253c5d18e82b751916ed41d64036c81"
    end
  end

  def install
    bin.install "xenseal"
    doc.install "README.md", "CLI.md", "NOTICE"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xenseal --version")
    (testpath/"hello.txt").write "hello"
    system bin/"xenseal", "keygen", "--no-passphrase", "-d", "keys"
    system bin/"xenseal", "sign", "-k", "keys/xenseal.key", "hello.txt"
    system bin/"xenseal", "verify", "-p", "keys/xenseal.pub", "hello.txt"
    rm testpath/"hello.txt"
    (testpath/"hello.txt").write "tampered"
    shell_output("#{bin}/xenseal verify -q -p keys/xenseal.pub hello.txt", 1)
  end
end
