# frozen_string_literal: true

module WorkloadPaths
  class Path2652
    INDEX = 2652
    MODEL_OFFSETS = [109, 91, 52, 51, 115, 165, 185, 183, 45].freeze
    SALT = 74260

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
