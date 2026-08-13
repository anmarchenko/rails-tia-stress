# frozen_string_literal: true

module WorkloadPaths
  class Path0354
    INDEX = 354
    MODEL_OFFSETS = [189, 116, 124, 184, 57, 153, 100, 198].freeze
    SALT = 25472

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
