# frozen_string_literal: true

module WorkloadPaths
  class Path1039
    INDEX = 1039
    MODEL_OFFSETS = [174, 119, 150, 112, 178, 154, 129, 38, 160].freeze
    SALT = 81767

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
