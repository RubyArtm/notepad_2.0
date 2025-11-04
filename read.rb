# frozen_string_literal: true

require_relative 'post'
require_relative 'memo'
require_relative 'link'
require_relative 'task'

require 'optparse'
require 'date'

options = {}

OptionParser.new do |opt|
  opt.banner = 'Usage: read.rb [options]'

  opt.on('-h', 'Help') do
    puts opt
    exit
  end

  opt.on('--type <POST_TYPE>', 'what type of posts to show' \
    '(by default, all posts are displayed)') { |o| options[:type] = o }
  opt.on('--id <POST_ID>', 'one post with the specified id number will be displayed') { |o| options[:id] = o }
  opt.on('--limit <NUMBER>', 'the number of recent posts will be displayed' \
    '(by default, all posts are displayed)') { |o| options[:limit] = o }
end.parse!

result = if options[:id].nil?
           Post.find_all(options[:limit], options[:type])
         else
           Post.find_by_id(options[:id])
         end

if result.is_a? Post
  puts "Post #{result.class.name}, id = #{options[:id]}"

  result.to_strings.each { |line| puts line }
else
  print '| id                 '
  print '| @type              '
  print '| @created_at        '
  print '| @text              '
  print '| @url               '
  print '| @due_date          '
  print '|'

  result.each do |row|
    puts

    row.each do |element|
      element_text = "| #{element.to_s.delete("\n\r")[0..17]}"
      element_text << ' ' * (21 - element_text.size)
      print element_text
    end

    print '|'
  end

  puts
end
