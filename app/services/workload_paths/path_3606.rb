# frozen_string_literal: true

module WorkloadPaths
  class Path3606
    INDEX = 3606
    MODEL_OFFSETS = [198, 136, 5, 193, 112, 133, 11, 9, 96, 152, 84, 169].freeze
    SALT = 73075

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
