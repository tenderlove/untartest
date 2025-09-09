# Test for extracting Ruby Gems

This is just a repo for profiling the speed of gem extraction in Ruby gems.
It just times how long it takes to extract the gems a new Rails application
depends on.

I run it like this:

```
$ ruby -I../rubygems/lib:../vernier/lib test.rb
```
