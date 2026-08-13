# frozen_string_literal: true

module WorkloadPaths
  class Path4296
    INDEX = 4296
    MODEL_OFFSETS = [142, 90, 36, 81, 21, 108, 64, 174, 95, 53, 101, 192].freeze
    SALT = 73390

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
