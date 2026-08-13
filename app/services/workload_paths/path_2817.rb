# frozen_string_literal: true

module WorkloadPaths
  class Path2817
    INDEX = 2817
    MODEL_OFFSETS = [16, 130, 175, 121, 4, 190, 34, 178, 168, 197, 149, 198].freeze
    SALT = 92989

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
