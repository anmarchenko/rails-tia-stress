# frozen_string_literal: true

module WorkloadPaths
  class Path1245
    INDEX = 1245
    MODEL_OFFSETS = [39, 16, 63, 68, 44, 194].freeze
    SALT = 63090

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
