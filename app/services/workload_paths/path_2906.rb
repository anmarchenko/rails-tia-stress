# frozen_string_literal: true

module WorkloadPaths
  class Path2906
    INDEX = 2906
    MODEL_OFFSETS = [65, 105, 132, 127, 199, 129, 141].freeze
    SALT = 59957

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
