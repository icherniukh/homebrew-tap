class Brewq < Formula
  include Language::Python::Virtualenv

  desc "Read-only Homebrew query and analytics tool"
  homepage "https://github.com/icherniukh/brewq"
  url "https://github.com/icherniukh/brewq/releases/download/v0.21.1/brewq-0.21.1.tar.gz"
  sha256 "cb9fcc1f533055f3e1262b01036513b798cf9b71071eb9a2656ecbe12626ffeb"
  license "MIT"
  depends_on "python@3.12"

  def install
    virtualenv_install_with_resources
  end

  def caveats
    <<~EOS
      Link the `bq` shorthand beside `brewq` when that name is free:
        brewq +setup
      An existing foreign `bq` is left unchanged.
    EOS
  end

  test do
    assert_match "brewq #{version}", shell_output("#{bin}/brewq --version")
  end
end
