# frozen_string_literal: true

module WorkloadPaths
  class Path4282
    INDEX = 4282
    MODEL_OFFSETS = [132, 110, 81, 51, 124, 43].freeze
    SALT = 18193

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
