# frozen_string_literal: true

module WorkloadPaths
  class Path6911
    INDEX = 6911
    MODEL_OFFSETS = [90, 100, 11, 85, 29, 30, 47, 110, 79, 140, 45, 178].freeze
    SALT = 94992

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
