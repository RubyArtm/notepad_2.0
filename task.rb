# frozen_string_literal: true

require 'date'

# Task represents a to-do item with a due date.
# It extends Post class to add deadline functionality for task management.
class Task < Post
  def initialize
    super

    @due_date = Time.now
  end

  def read_from_console
    puts 'What needs to be done?'
    @text = $stdin.gets.chomp

    puts 'By what date? Please enter the date in DD.MM.YYYY format.'
    input = $stdin.gets.chomp

    @due_date = Date.parse(input)
  end

  def to_strings
    deadline = "Deadline: #{@due_date.strftime('%Y.%m.%d')}"
    time_string = "Created: #{@created_at.strftime('%Y.%m.%d, %H:%M:%S')} \n\r"

    [deadline, @text, time_string]
  end

  def to_db_hash
    super.merge('text' => @text, 'due_date' => @due_date.to_s)
  end

  def load_data(data_hash)
    super
    @due_date = Date.parse(data_hash['due_date'])
  end
end
