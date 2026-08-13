# frozen_string_literal: true

module WorkloadPaths
  class Path2734
    INDEX = 2734
    MODEL_OFFSETS = [135, 192, 140, 195, 132, 94, 127, 133, 162, 6, 3, 121].freeze
    SALT = 74573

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
