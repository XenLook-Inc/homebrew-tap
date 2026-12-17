# Copyright (c) 2026 XenLook. Licensed under MIT OR Apache-2.0.
class Xenseal < Formula
  desc "Post-quantum file signatures (RFC 10073 ML-DSA-65 + Ed25519)"
  homepage "https://github.com/XenLook-Inc/xenseal"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/XenLook-Inc/xenseal/releases/download/v0.1.2/xenseal-v0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "e0e915bb62476f21afafb66c179bac0244127104a0596d3d90be60788ddb7209"
    end
    on_intel do
      url "https://github.com/XenLook-Inc/xenseal/releases/download/v0.1.2/xenseal-v0.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "4c4400a60938ff7749f6c8b8cc52d96354d89d417c132780be0a1aa972069390"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/XenLook-Inc/xenseal/releases/download/v0.1.2/xenseal-v0.1.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7a77d16dab96c15a1aa5a9c4827a27e1823882bda03ae6435ed6fb807dd29b89"
    end
    on_intel do
      url "https://github.com/XenLook-Inc/xenseal/releases/download/v0.1.2/xenseal-v0.1.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3f7852573cc4eedc992ecf675f6b2c3441141fb06740372bc08e008b3b6665c3"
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
