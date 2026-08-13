# frozen_string_literal: true

module WorkloadPaths
  class Path3410
    INDEX = 3410
    MODEL_OFFSETS = [9, 143, 28, 83, 25, 99, 74, 195, 198, 32, 69, 90].freeze
    SALT = 14565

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
