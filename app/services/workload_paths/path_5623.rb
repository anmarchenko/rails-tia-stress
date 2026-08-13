# frozen_string_literal: true

module WorkloadPaths
  class Path5623
    INDEX = 5623
    MODEL_OFFSETS = [97, 186, 98, 170, 149, 182, 144, 22, 157].freeze
    SALT = 43358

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
