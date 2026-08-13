# frozen_string_literal: true

module WorkloadPaths
  class Path3302
    INDEX = 3302
    MODEL_OFFSETS = [182, 127, 44, 54, 186, 176, 153, 101].freeze
    SALT = 27334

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
