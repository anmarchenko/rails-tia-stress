# frozen_string_literal: true

module WorkloadPaths
  class Path3130
    INDEX = 3130
    MODEL_OFFSETS = [42, 38, 129, 155, 105, 36, 61, 29].freeze
    SALT = 64975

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
