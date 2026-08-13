# frozen_string_literal: true

module WorkloadPaths
  class Path3346
    INDEX = 3346
    MODEL_OFFSETS = [31, 8, 16, 146, 75, 187, 2, 145].freeze
    SALT = 65226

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
