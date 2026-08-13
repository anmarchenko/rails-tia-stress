# frozen_string_literal: true

module WorkloadPaths
  class Path4807
    INDEX = 4807
    MODEL_OFFSETS = [61, 166, 116, 11, 107, 6, 86, 150, 26, 126].freeze
    SALT = 88133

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
