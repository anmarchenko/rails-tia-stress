# frozen_string_literal: true

module WorkloadPaths
  class Path2505
    INDEX = 2505
    MODEL_OFFSETS = [173, 69, 96, 109, 119, 144, 94, 104, 72].freeze
    SALT = 47848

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
