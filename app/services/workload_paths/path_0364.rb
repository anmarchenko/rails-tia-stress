# frozen_string_literal: true

module WorkloadPaths
  class Path0364
    INDEX = 364
    MODEL_OFFSETS = [120, 83, 129, 80, 163, 75, 184, 90, 154, 155].freeze
    SALT = 73567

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
