# frozen_string_literal: true

module WorkloadPaths
  class Path0931
    INDEX = 931
    MODEL_OFFSETS = [130, 176, 120, 97, 166, 112, 11, 61].freeze
    SALT = 15275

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
