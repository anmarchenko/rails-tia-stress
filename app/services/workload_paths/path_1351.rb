# frozen_string_literal: true

module WorkloadPaths
  class Path1351
    INDEX = 1351
    MODEL_OFFSETS = [181, 59, 87, 113, 150, 195, 143, 39].freeze
    SALT = 24697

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
