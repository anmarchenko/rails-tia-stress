# frozen_string_literal: true

module WorkloadPaths
  class Path1232
    INDEX = 1232
    MODEL_OFFSETS = [50, 29, 31, 48, 96].freeze
    SALT = 14906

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
