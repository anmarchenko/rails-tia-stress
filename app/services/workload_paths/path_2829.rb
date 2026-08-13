# frozen_string_literal: true

module WorkloadPaths
  class Path2829
    INDEX = 2829
    MODEL_OFFSETS = [112, 28, 126, 9, 163, 111, 189, 24, 11, 49, 164, 137].freeze
    SALT = 40449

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
