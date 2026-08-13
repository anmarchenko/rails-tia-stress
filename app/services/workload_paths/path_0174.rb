# frozen_string_literal: true

module WorkloadPaths
  class Path0174
    INDEX = 174
    MODEL_OFFSETS = [21, 50, 32, 92, 98, 124, 173, 166, 178].freeze
    SALT = 58548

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
