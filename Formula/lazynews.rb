class Lazynews < Formula
  desc "A hacker news reader for the terminal"
  homepage "https://github.com/runhum/lazynews"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/runhum/lazynews/releases/download/v0.1.0/lazynews-aarch64-apple-darwin.tar.xz"
      sha256 "555d7383eeba7adcf8796244c1593bfe69af9a252ffca96623f9c5a4e22f33d1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/runhum/lazynews/releases/download/v0.1.0/lazynews-x86_64-apple-darwin.tar.xz"
      sha256 "d31050ea2643df4918c6bcaeff56f3b7271b0075993f31f4309ba74ab5fd9dc4"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/runhum/lazynews/releases/download/v0.1.0/lazynews-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "943a02c55dcc9ce8b338e90be197ab67825a29b89429be58cc4da17cb2253e1d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/runhum/lazynews/releases/download/v0.1.0/lazynews-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "8a83350cb742b3d5ae22b2138781a480691cd66436445dc2e87c073327cad52d"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":              {},
    "aarch64-unknown-linux-gnu":         {},
    "x86_64-apple-darwin":               {},
    "x86_64-unknown-linux-gnu":          {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    bin.install "lazynews" if OS.mac? && Hardware::CPU.arm?
    bin.install "lazynews" if OS.mac? && Hardware::CPU.intel?
    bin.install "lazynews" if OS.linux? && Hardware::CPU.arm?
    bin.install "lazynews" if OS.linux? && Hardware::CPU.intel?

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
