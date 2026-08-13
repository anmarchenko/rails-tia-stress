# frozen_string_literal: true

module WorkloadPaths
  class Path1678
    INDEX = 1678
    MODEL_OFFSETS = [100, 48, 159, 28, 25, 63, 77, 143].freeze
    SALT = 72662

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
