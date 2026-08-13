# frozen_string_literal: true

module WorkloadPaths
  class Path3429
    INDEX = 3429
    MODEL_OFFSETS = [125, 86, 28, 130, 27, 103, 170, 45, 84, 0].freeze
    SALT = 23948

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
