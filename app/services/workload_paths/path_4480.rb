# frozen_string_literal: true

module WorkloadPaths
  class Path4480
    INDEX = 4480
    MODEL_OFFSETS = [8, 16, 147, 21, 44, 79].freeze
    SALT = 31657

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
