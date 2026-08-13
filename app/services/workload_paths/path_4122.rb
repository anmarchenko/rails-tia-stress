# frozen_string_literal: true

module WorkloadPaths
  class Path4122
    INDEX = 4122
    MODEL_OFFSETS = [94, 127, 84, 187, 54, 160, 121, 68, 30, 44].freeze
    SALT = 13673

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
