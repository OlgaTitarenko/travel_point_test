# frozen_string_literal: true

class Animal
  attr_reader :species, :age, :sex

  @all_animals = []

  class << self
    attr_accessor :all_animals
  end

  def initialize(species, age, sex)
    @species = species
    @age = age
    @sex = sex
    self.class.all_animals << self
  end

  # Class method to get all animals as a collection
  def self.all
    AnimalCollection.new(all_animals)
  end

  # Scope method for filtering by species
  def self.monkeys
    all.where(species: 'monkey')
  end
end

# Collection class to handle chainable queries
class AnimalCollection
  include Enumerable

  def initialize(animals)
    @animals = animals
  end

  def each(&block)
    @animals.each(&block)
  end

  # Filter by species
  def where(conditions)
    filtered = @animals.select { |animal| animal.species == conditions[:species] }
    AnimalCollection.new(filtered)
  end

  # Filter by age less than
  def age_less_than(value)
    filtered = @animals.select { |animal| animal.age < value }
    AnimalCollection.new(filtered)
  end

  # Filter by male sex
  def males
    filtered = @animals.select { |animal| animal.sex == 'male' }
    AnimalCollection.new(filtered)
  end

  # Filter by female sex
  def females
    filtered = @animals.select { |animal| animal.sex == 'female' }
    AnimalCollection.new(filtered)
  end

  # Display results
  def inspect
    @animals.map do |animal|
      "#{animal.species} (age: #{animal.age}, sex: #{animal.sex})"
    end.join("\n")
  end
end

# Create the animals from the table
Animal.new('monkey', 3, 'male')
Animal.new('squirrel', 5, 'female')
Animal.new('monkey', 1, 'male')
Animal.new('monkey', 11, 'male')

# Test the filter
puts 'Filter: Animal.monkeys.age_less_than(5).males'
puts 'Results:'
results = Animal.monkeys.age_less_than(5).males
puts results.inspect
