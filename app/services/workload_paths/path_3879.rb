# frozen_string_literal: true

module WorkloadPaths
  class Path3879
    INDEX = 3879
    MODEL_OFFSETS = [197, 168, 119, 195, 165, 78, 21, 178, 123, 36, 75].freeze
    SALT = 46901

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
