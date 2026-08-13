# frozen_string_literal: true

module WorkloadPaths
  class Path2464
    INDEX = 2464
    MODEL_OFFSETS = [121, 67, 133, 94, 63, 93, 9, 82, 32, 44, 193].freeze
    SALT = 96809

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
