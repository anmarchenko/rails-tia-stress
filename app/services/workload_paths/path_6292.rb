# frozen_string_literal: true

module WorkloadPaths
  class Path6292
    INDEX = 6292
    MODEL_OFFSETS = [116, 46, 79, 118, 9, 88, 91, 152, 144, 162, 137, 199].freeze
    SALT = 60359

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
