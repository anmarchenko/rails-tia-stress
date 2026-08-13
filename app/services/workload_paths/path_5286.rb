# frozen_string_literal: true

module WorkloadPaths
  class Path5286
    INDEX = 5286
    MODEL_OFFSETS = [85, 23, 1, 61, 49, 162, 62, 38, 198, 36].freeze
    SALT = 21553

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
