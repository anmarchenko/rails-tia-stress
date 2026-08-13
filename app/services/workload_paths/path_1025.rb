# frozen_string_literal: true

module WorkloadPaths
  class Path1025
    INDEX = 1025
    MODEL_OFFSETS = [98, 104, 178, 27, 24, 142, 118].freeze
    SALT = 57421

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
