class Lazynews < Formula
  desc "A hacker news reader for the terminal"
  homepage "https://github.com/runhum/lazynews"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/runhum/lazynews/releases/download/v0.2.0/lazynews-aarch64-apple-darwin.tar.xz"
      sha256 "8462ddfadadd7db96e67a22ad69692fbe8f370ffdc5d195eb63cd48136e2e50f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/runhum/lazynews/releases/download/v0.2.0/lazynews-x86_64-apple-darwin.tar.xz"
      sha256 "3a6071f18582a15ec625333fd74e7032d18e1c6e65b61fec9dc353270381b3bb"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/runhum/lazynews/releases/download/v0.2.0/lazynews-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "b4f9e87cdb4298793e56e8a5bc31f4887a4298c9e1dddb2d47a850147ce8c0a3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/runhum/lazynews/releases/download/v0.2.0/lazynews-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f326958472e3680b3af73c3e05302f980d365b801fa83a3f694fa9e9df160de8"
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
