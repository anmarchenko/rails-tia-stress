# frozen_string_literal: true

module WorkloadPaths
  class Path0127
    INDEX = 127
    MODEL_OFFSETS = [60, 46, 91, 82, 13, 122, 130, 128, 164, 126].freeze
    SALT = 97521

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
