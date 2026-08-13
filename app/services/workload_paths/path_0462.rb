# frozen_string_literal: true

module WorkloadPaths
  class Path0462
    INDEX = 462
    MODEL_OFFSETS = [29, 1, 159, 196, 106, 178, 61, 11].freeze
    SALT = 30385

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
