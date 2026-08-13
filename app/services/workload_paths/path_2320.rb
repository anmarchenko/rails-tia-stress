# frozen_string_literal: true

module WorkloadPaths
  class Path2320
    INDEX = 2320
    MODEL_OFFSETS = [119, 76, 66, 106, 115, 127, 98, 148].freeze
    SALT = 24418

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
