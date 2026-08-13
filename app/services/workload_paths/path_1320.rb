# frozen_string_literal: true

module WorkloadPaths
  class Path1320
    INDEX = 1320
    MODEL_OFFSETS = [43, 119, 167, 197, 26, 158, 116, 159, 23, 53, 168].freeze
    SALT = 15458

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
