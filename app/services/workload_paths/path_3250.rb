# frozen_string_literal: true

module WorkloadPaths
  class Path3250
    INDEX = 3250
    MODEL_OFFSETS = [167, 149, 162, 49, 27, 172, 32, 197, 115].freeze
    SALT = 82694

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
