Gem::Specification.new do |s|
  s.name = 'cama_plandalf'
  s.version = '1.0.0'
  s.required_ruby_version = '>= 3.4'
  s.authors = ['Plandalf']
  s.summary = 'Add Checkouts and Deadline timers to Camaleon CMS.'
  s.homepage = 'https://github.com/plandalf/cama_plandalf'
  s.license = 'MIT'
  s.files = Dir['app/**/*.*', 'lib/**/*.rb', 'config/*', 'README.md', 'LICENSE', 'CHANGELOG.md', 'logo.png']
  s.add_dependency 'camaleon_cms', '~> 2.9.4'
end
