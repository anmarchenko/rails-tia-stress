# frozen_string_literal: true

module WorkloadPaths
  class Path6332
    INDEX = 6332
    MODEL_OFFSETS = [140, 37, 52, 146, 87, 107, 131, 60].freeze
    SALT = 23523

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
