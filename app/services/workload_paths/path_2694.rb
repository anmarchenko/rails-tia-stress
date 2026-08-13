# frozen_string_literal: true

module WorkloadPaths
  class Path2694
    INDEX = 2694
    MODEL_OFFSETS = [87, 48, 79, 69, 93, 33, 197].freeze
    SALT = 99943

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
