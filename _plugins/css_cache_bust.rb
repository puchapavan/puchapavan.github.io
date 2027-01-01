# frozen_string_literal: true

# jekyll-cache-bust hashes assets/_sass, which this site does not have, so main.css
# kept the same ?v= tag after every style change and returning visitors saw old styles.
# This hashes the files that main.css is really built from.
require 'digest/md5'

module Jekyll
  module SiteCssCacheBust
    SOURCES = ['_sass/**/*.scss', 'Gemfile.lock', '_config.yml'].freeze

    def bust_css_cache(file_name)
      root = @context.registers[:site].source
      files = SOURCES.flat_map { |pattern| Dir[File.join(root, pattern)].sort }
      "#{file_name}?v=#{Digest::MD5.hexdigest(files.map { |f| File.read(f) }.join)}"
    end
  end
end

Liquid::Template.register_filter(Jekyll::SiteCssCacheBust)
