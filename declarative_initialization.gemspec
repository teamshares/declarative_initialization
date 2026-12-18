# frozen_string_literal: true

require_relative "lib/declarative_initialization/version"

Gem::Specification.new do |spec|
  spec.name = "declarative_initialization"
  spec.version = DeclarativeInitialization::VERSION
  spec.authors = ["Kali Donovan"]
  spec.email = ["kali@teamshares.com"]

  spec.summary = "Reduce initialization boilerplate for Ruby classes"
  spec.description = "A declarative replacement for `def initialize` in keyword-argument-based POROs."
  spec.homepage = "https://github.com/teamshares/declarative_initialization"
  spec.required_ruby_version = ">= 3.0.0"

  # spec.metadata["allowed_push_host"] = "TODO: Set to your gem server 'https://example.com'"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/teamshares/declarative_initialization"
  spec.metadata["changelog_uri"] = "https://github.com/teamshares/declarative_initialization/blob/main/CHANGELOG.md"

  # Specify which files should be added to the gem when it is released.
  # The `git ls-files -z` loads the files in the RubyGem that have been added into git.
  spec.files = Dir.chdir(__dir__) do
    `git ls-files -z`.split("\x0").reject do |f|
      (File.expand_path(f) == __FILE__) ||
        f.start_with?(*%w[bin/ test/ spec/ features/ .git .github appveyor Gemfile])
    end
  end
  spec.bindir = "exe"
  spec.executables = spec.files.grep(%r{\Aexe/}) { |f| File.basename(f) }
  spec.require_paths = ["lib"]

  # logger left the default gems in Ruby 4.0; lib/declarative_initialization/internal.rb requires it.
  spec.add_dependency "logger"

  # For more information and examples about making a new gem, check out our
  # guide at: https://bundler.io/guides/creating_gem.html
end
