# frozen_string_literal: true

module WorkloadPaths
  class Path3793
    INDEX = 3793
    MODEL_OFFSETS = [192, 174, 72, 38, 82, 92, 173, 14, 71, 55].freeze
    SALT = 26600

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
