# frozen_string_literal: true

module WorkloadPaths
  class Path1633
    INDEX = 1633
    MODEL_OFFSETS = [152, 32, 179, 160, 15, 77, 103, 48, 70].freeze
    SALT = 81673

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
