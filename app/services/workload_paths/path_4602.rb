# frozen_string_literal: true

module WorkloadPaths
  class Path4602
    INDEX = 4602
    MODEL_OFFSETS = [23, 169, 70, 58, 161, 129, 74, 44, 139, 1, 63, 17].freeze
    SALT = 52193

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
