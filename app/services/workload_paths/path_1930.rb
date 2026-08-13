# frozen_string_literal: true

module WorkloadPaths
  class Path1930
    INDEX = 1930
    MODEL_OFFSETS = [88, 149, 129, 79, 164, 94, 33].freeze
    SALT = 54577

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
