require "rubygems"
require "rubygems/package"
require "fileutils"
require "vernier"

def time
  x = Process.clock_gettime(Process::CLOCK_MONOTONIC)
  yield
  Process.clock_gettime(Process::CLOCK_MONOTONIC) - x
end

def gem_size srcdir
  Dir.entries(srcdir).map { |gem|
    srcname = File.join srcdir, gem
    next(0) if File.directory? srcname

    File.stat(srcname).size
  }.sum
end

def install srcdir, dstdir
  Dir.entries(srcdir).each do |gem|
    srcname = File.join srcdir, gem
    next if File.directory? srcname

    dstname = File.join dstdir, File.basename(gem, ".gem")

    fs = Gem::Package::FileSource.new(srcname)
    package = Gem::Package.new fs, nil
    package.extract_files dstname
  end
end

srcdir = "gem_downloads"
dstdir = "gem_install"

if ARGV[0] == "profile"
  FileUtils.rm_rf dstdir
  Dir.mkdir dstdir

  Vernier.profile(out: "time_profile.json") do
    time { install srcdir, dstdir }
  end
else
  mib = gem_size(srcdir) / (1024 * 1024)

  times = 20.times.map {
    FileUtils.rm_rf dstdir
    Dir.mkdir dstdir

    time { install srcdir, dstdir }
  }.sort

  mean = times.sum / times.length
  sum = times.sum(0.0) { |e| (e - mean) ** 2 }
  variance = sum / (times.length - 1)
  stddev = Math.sqrt(variance)

  p MEAN: mean
  p stddev: stddev
  p "mib/s": (mib / mean)
end
