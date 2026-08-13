# frozen_string_literal: true

module WorkloadPaths
  class Path0277
    INDEX = 277
    MODEL_OFFSETS = [76, 99, 13, 97].freeze
    SALT = 19524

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
