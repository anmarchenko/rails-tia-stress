# frozen_string_literal: true

module WorkloadPaths
  class Path2675
    INDEX = 2675
    MODEL_OFFSETS = [108, 74, 149, 127, 9, 142, 145, 157, 101].freeze
    SALT = 96004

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
