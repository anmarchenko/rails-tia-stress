# frozen_string_literal: true

module WorkloadPaths
  class Path1984
    INDEX = 1984
    MODEL_OFFSETS = [6, 192, 93, 39, 78, 69, 68, 145, 183, 5, 73].freeze
    SALT = 51278

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end
