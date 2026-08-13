# frozen_string_literal: true

module WorkloadPaths
  class Path5138
    INDEX = 5138
    MODEL_OFFSETS = [153, 77, 23, 137, 170, 31, 32, 177, 43].freeze
    SALT = 80193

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
