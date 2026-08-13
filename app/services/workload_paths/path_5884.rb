# frozen_string_literal: true

module WorkloadPaths
  class Path5884
    INDEX = 5884
    MODEL_OFFSETS = [136, 50, 196, 194, 83, 78, 1, 26, 4, 150, 8].freeze
    SALT = 44764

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
