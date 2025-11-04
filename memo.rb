# frozen_string_literal: true

# Memo represents a simple text note entry.
# It extends Post class to handle multi-line text notes that users can write
# until they type 'end' to finish the entry.
class Memo < Post
  def read_from_console
    puts 'New note (to finish writing, type "end" and press Enter):'

    line = nil

    until line == 'end'
      line = $stdin.gets.chomp
      @text << line
    end

    @text.pop
  end

  def to_strings
    time_string = "Created: #{@created_at.strftime('%Y.%m.%d, %H:%M:%S')}\n\r"

    @text.unshift(time_string)
  end

  def to_db_hash
    super.merge('text' => @text.join('\n\r'))
  end

  def load_data(data_hash)
    super(data_hash)
    @text = data_hash['text'].split('\n\r')
  end
end
