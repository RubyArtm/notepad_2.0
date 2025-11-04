# frozen_string_literal: true

# Link represents a bookmarked URL with a description.
# It extends Post class to store web links along with their descriptions
# for quick reference and organization.
class Link < Post
  def initialize
    super

    @url = ''
  end

  def read_from_console
    puts 'Link address (url):'
    @url = $stdin.gets.chomp

    puts 'A short description of the link is required:'
    @text = $stdin.gets.chomp
  end

  def to_strings
    time_string = "Created: #{@created_at.strftime('%Y.%m.%d, %H:%M:%S')} \n\r"

    [@url, @text, time_string]
  end

  def to_db_hash
    super.merge('text' => @text, 'url' => @url)
  end

  def load_data(data_hash)
    super
    @url = data_hash['url']
  end
end
