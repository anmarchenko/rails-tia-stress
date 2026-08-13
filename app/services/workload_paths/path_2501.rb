# frozen_string_literal: true

module WorkloadPaths
  class Path2501
    INDEX = 2501
    MODEL_OFFSETS = [101, 195, 52, 1, 100, 130, 146, 92].freeze
    SALT = 93811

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
