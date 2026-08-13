# frozen_string_literal: true

module WorkloadPaths
  class Path6810
    INDEX = 6810
    MODEL_OFFSETS = [150, 140, 80, 90, 9, 99].freeze
    SALT = 25523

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
