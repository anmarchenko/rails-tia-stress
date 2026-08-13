# frozen_string_literal: true

module WorkloadPaths
  class Path2580
    INDEX = 2580
    MODEL_OFFSETS = [72, 3, 102, 52, 179, 196, 118, 27, 158, 18, 164].freeze
    SALT = 63818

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
