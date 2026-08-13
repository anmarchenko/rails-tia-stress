# frozen_string_literal: true

module WorkloadPaths
  class Path3957
    INDEX = 3957
    MODEL_OFFSETS = [156, 117, 76, 69, 80, 47].freeze
    SALT = 98544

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
