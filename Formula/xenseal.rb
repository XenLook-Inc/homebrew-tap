# Copyright (c) 2026 XenLook. Licensed under MIT OR Apache-2.0.
class Xenseal < Formula
  desc "Post-quantum file signatures (RFC 10073 ML-DSA-65 + Ed25519)"
  homepage "https://github.com/XenLook-Inc/xenseal"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/XenLook-Inc/xenseal/releases/download/v0.1.3/xenseal-v0.1.3-aarch64-apple-darwin.tar.gz"
      sha256 "5b302229486ed52237853f5a3c9a11e67790ee7155130205e76ca851f6163f19"
    end
    on_intel do
      url "https://github.com/XenLook-Inc/xenseal/releases/download/v0.1.3/xenseal-v0.1.3-x86_64-apple-darwin.tar.gz"
      sha256 "76e102cdfed3492c7ace9da9982b7fdb31871c4d5472c7f445c61d6765e38428"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/XenLook-Inc/xenseal/releases/download/v0.1.3/xenseal-v0.1.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5c1e51342fd68c9aa6a5a938b721d7b223998e8f372ac7b11bb8c8aa18150cbe"
    end
    on_intel do
      url "https://github.com/XenLook-Inc/xenseal/releases/download/v0.1.3/xenseal-v0.1.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "48f99bd5fb4e7562bedf591d8be84fe64741929f803fb493fd38529f8653745c"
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
