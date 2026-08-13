# frozen_string_literal: true

module WorkloadPaths
  class Path5795
    INDEX = 5795
    MODEL_OFFSETS = [199, 178, 188, 14, 194, 39, 75, 156, 7, 0, 148].freeze
    SALT = 71452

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
