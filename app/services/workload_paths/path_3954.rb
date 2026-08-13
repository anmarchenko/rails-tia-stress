# frozen_string_literal: true

module WorkloadPaths
  class Path3954
    INDEX = 3954
    MODEL_OFFSETS = [12, 50, 122, 13, 115, 81, 38, 153, 123].freeze
    SALT = 57957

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
