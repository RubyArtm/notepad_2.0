# frozen_string_literal: true

require_relative 'post'
require_relative 'memo'
require_relative 'link'
require_relative 'task'

puts "Hi, I'm your notebook!"
puts 'Saving new notes to an SQLite database.'
puts
puts 'What do you want to save in your notebook?'

choices = Post.post_types.keys

choice = -1
until choice >= 0 && choice < choices.size
  choices.each_with_index do |type, index|
    puts "\t#{index}. #{type}"
  end
  choice = gets.to_i
end

entry = Post.create(choices[choice])

entry.read_from_console

rowid = entry.save_to_db

puts "The entry is saved in the database, id = #{rowid}"
