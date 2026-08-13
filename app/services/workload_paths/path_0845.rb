# frozen_string_literal: true

module WorkloadPaths
  class Path0845
    INDEX = 845
    MODEL_OFFSETS = [195, 44, 163, 196, 2, 185].freeze
    SALT = 64820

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
