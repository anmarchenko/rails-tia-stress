# frozen_string_literal: true

module WorkloadPaths
  class Path3398
    INDEX = 3398
    MODEL_OFFSETS = [197, 130, 170, 180, 66, 90, 81, 115].freeze
    SALT = 42034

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
