# frozen_string_literal: true

module WorkloadPaths
  class Path5508
    INDEX = 5508
    MODEL_OFFSETS = [183, 90, 178, 16, 39, 107, 54, 44, 118, 0].freeze
    SALT = 90313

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
