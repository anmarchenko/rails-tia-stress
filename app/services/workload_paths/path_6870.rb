# frozen_string_literal: true

module WorkloadPaths
  class Path6870
    INDEX = 6870
    MODEL_OFFSETS = [181, 69, 0, 88, 146, 23, 14, 116].freeze
    SALT = 39523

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
