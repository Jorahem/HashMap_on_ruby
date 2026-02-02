class HashMap
  def initialize
    @capacity = 16
    @load_factor = 0.75
    @buckets = Array.new(@capacity) { [] }
    @size = 0
  end

  def hash(key)
    hash_code = 0
    prime = 31
    key.each_char { |c| hash_code = prime * hash_code + c.ord }
    hash_code
  end

  def set(key, value)
    index = hash(key) % @capacity
    raise IndexError if index < 0 || index >= @buckets.length

    bucket = @buckets[index]

    bucket.each do |pair|
      if pair[0] == key
        pair[1] = value
        return
      end
    end

    bucket << [key, value]
    @size += 1
  end

  def get(key)
    index = hash(key) % @capacity
    bucket = @buckets[index]

    bucket.each do |pair|
      return pair[1] if pair[0] == key
    end

    nil
  end

  def length
    @size
  end
end
test = HashMap.new

test.set("apple", "red")
test.set("banana", "yellow")
test.set("apple", "green") # overwrite

puts test.get("apple")   # green
puts test.get("banana") # yellow
puts test.length        # 2
