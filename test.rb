require "rubygems"
require "rubygems/package"
require "fileutils"
require "vernier"

def time
  x = Process.clock_gettime(Process::CLOCK_MONOTONIC)
  yield
  Process.clock_gettime(Process::CLOCK_MONOTONIC) - x
end

srcdir = "gem_downloads"
dstdir = "gem_install"

Dir.mkdir(dstdir) unless File.exist? dstdir

Dir.entries(srcdir).each do |gem|
  fname = File.join srcdir, gem
  next if File.directory? fname

  fs = Gem::Package::FileSource.new(fname)
  package = Gem::Package.new fs, nil
  p package
  p fs
end
exit
#Vernier.profile(out: "time_profile.json") do
FileUtils.rm_rf "xxx"
p time {
  200.times do |i|
    package.extract_files "xxx/g#{i}"
  end
}
#end
