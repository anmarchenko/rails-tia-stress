# frozen_string_literal: true

module WorkloadPaths
  class Path3133
    INDEX = 3133
    MODEL_OFFSETS = [31, 20, 132, 183, 107, 10, 156, 165, 21, 116].freeze
    SALT = 14405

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
