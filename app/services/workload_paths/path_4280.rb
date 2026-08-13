# frozen_string_literal: true

module WorkloadPaths
  class Path4280
    INDEX = 4280
    MODEL_OFFSETS = [87, 33, 79, 131, 162, 56, 163, 90, 81].freeze
    SALT = 83254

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
