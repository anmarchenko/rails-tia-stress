# frozen_string_literal: true

module WorkloadPaths
  class Path2123
    INDEX = 2123
    MODEL_OFFSETS = [159, 122, 86, 26, 182, 60, 14, 56].freeze
    SALT = 72811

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
