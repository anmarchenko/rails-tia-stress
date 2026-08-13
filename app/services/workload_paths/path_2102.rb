# frozen_string_literal: true

module WorkloadPaths
  class Path2102
    INDEX = 2102
    MODEL_OFFSETS = [198, 90, 138, 78, 92, 115, 81, 66, 101].freeze
    SALT = 99396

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
