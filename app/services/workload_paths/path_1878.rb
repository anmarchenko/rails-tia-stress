# frozen_string_literal: true

module WorkloadPaths
  class Path1878
    INDEX = 1878
    MODEL_OFFSETS = [151, 60, 174, 62, 39, 128, 105, 21, 99, 77, 170, 48].freeze
    SALT = 79722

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
