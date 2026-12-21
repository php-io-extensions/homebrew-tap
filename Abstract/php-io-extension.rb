# typed: false
# frozen_string_literal: true

# What every php-io-extension formula shares. A file in Formula/ is written by extensions/formula.rb
# and names only what differs: the source, the PHP it is for and the extension.
class PhpIoExtension < Formula
  class << self
    attr_reader :extension_name, :php_series, :php_formula, :thread_safe, :ini_file,
                :configure_options, :required_extensions

    # series is 8.4; php is the formula of the PHP the module is built against and loaded by.
    def php_extension(name, series:, php:, zts:, priority:, configure:, requires:)
      @extension_name = name
      @php_series = series
      @php_formula = php
      @thread_safe = zts
      @configure_options = configure
      @required_extensions = requires
      @ini_file = "php/#{zts ? "#{series}-zts" : series}/conf.d/#{priority}-#{name}.ini"
      ini_file = @ini_file

      depends_on "autoconf" => :build
      depends_on "pkgconf" => :build
      depends_on :macos

      # One tap packages the thread-safe PHP, so it is installed with the extension. Two package the
      # other under one name, and the module loads into either: the formula chooses neither.
      if zts
        depends_on php
      else
        depends_on php => [:build, :test]
      end

      # The formula owns this file: an older one of the same name is replaced
      post_install_steps do
        mkdir_p File.dirname(ini_file), base: :etc
        write_file ini_file, "extension=\"{{opt_prefix}}/#{name}.so\"\n", base: :etc
      end
    end
  end

  def install
    name = self.class.extension_name
    php_bin = Formula[self.class.php_formula].opt_bin
    php = php_bin/"php"

    series = Utils.safe_popen_read(php_bin/"php-config", "--version")[/\A\d+\.\d+/]
    if series != self.class.php_series
      odie "#{self.class.php_formula} is PHP #{series}; this formula is for PHP #{self.class.php_series}"
    end

    thread_safe = Utils.safe_popen_read(php, "-n", "-r", "echo PHP_ZTS;") == "1"
    if thread_safe != self.class.thread_safe
      odie "#{self.class.php_formula} is #{thread_safe ? "" : "not "}thread safe; this formula needs the opposite"
    end

    compiled_in = Utils.safe_popen_read(php, "-n", "-m").downcase.lines.map(&:strip)
    missing = self.class.required_extensions - compiled_in
    odie "#{self.class.php_formula} has no #{missing.join(", ")}, which #{name} requires" unless missing.empty?

    # Homebrew shows a build the formulae it depends on and hides what those depend on in turn. A library's
    # .pc file names them, and pkg-config refuses the library when it cannot find them. They are read from
    # the installed kegs: recursive_dependencies merges a formula reached both as a test dependency and as a
    # run-time one (xorgproto, under cairo's libx11) into a test dependency, and so leaves it out.
    # The compiler shim drops every -I and -L into a keg whose formula HOMEBREW_DEPENDENCIES does not name,
    # and Homebrew names there only the formula's own dependencies, not what a build dependency depends on:
    # cairo's headers include freetype's ft2build.h, from a keg the shim would hide. They are named there too.
    named = ENV.fetch("HOMEBREW_DEPENDENCIES", "").split(",")
    deps.reject(&:test?).each do |dependency|
      dependency.to_formula.runtime_dependencies.each do |inner|
        ENV.append_path "PKG_CONFIG_PATH", inner.to_formula.opt_lib/"pkgconfig"
        ENV.append_path "PKG_CONFIG_PATH", inner.to_formula.opt_share/"pkgconfig"
        named << inner.name
      end
    end
    ENV["HOMEBREW_DEPENDENCIES"] = named.uniq.join(",")

    ENV["PHP_AUTOCONF"] = Formula["autoconf"].opt_bin/"autoconf"
    ENV["PHP_AUTOHEADER"] = Formula["autoconf"].opt_bin/"autoheader"
    system php_bin/"phpize"
    system "./configure", "--with-php-config=#{php_bin}/php-config", *self.class.configure_options
    system "make"
    # At the top of the keg, which Homebrew links nowhere: the two formulae of a series hold a file of one name
    prefix.install "modules/#{name}.so"
  end

  def caveats
    <<~EOS
      #{self.class.extension_name} is enabled for PHP #{self.class.php_series}#{" (thread safe)" if self.class.thread_safe} by
        #{etc/self.class.ini_file}
      Homebrew leaves that file in place when the formula is uninstalled. Remove it then:
        rm #{etc/self.class.ini_file}
    EOS
  end

  test do
    name = self.class.extension_name
    php = Formula[self.class.php_formula].opt_bin/"php"
    module_path = opt_prefix/"#{name}.so"

    # The module itself loads, whatever the .ini files on this machine say
    system php, "-n", "-d", "extension=#{module_path}", "-r", "exit(extension_loaded('#{name}') ? 0 : 1);"

    # And the .ini this formula wrote is what loads it
    assert_match module_path.to_s, (etc/self.class.ini_file).read
    assert_match(/^#{Regexp.escape(name)}$/i, shell_output("#{php} -m"))
  end
end
