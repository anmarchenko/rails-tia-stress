# frozen_string_literal: true

module WorkloadPaths
  class Path3737
    INDEX = 3737
    MODEL_OFFSETS = [136, 80, 174, 33, 18].freeze
    SALT = 89020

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
