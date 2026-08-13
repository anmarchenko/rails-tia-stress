# frozen_string_literal: true

module WorkloadPaths
  class Path2671
    INDEX = 2671
    MODEL_OFFSETS = [198, 85, 7, 195, 94, 101, 123, 92, 70, 133].freeze
    SALT = 79525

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
