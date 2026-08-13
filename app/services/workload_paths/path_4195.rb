# frozen_string_literal: true

module WorkloadPaths
  class Path4195
    INDEX = 4195
    MODEL_OFFSETS = [45, 98, 106, 186, 119, 107, 162, 121, 194, 36, 24].freeze
    SALT = 42755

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
