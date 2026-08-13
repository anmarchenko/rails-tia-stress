# frozen_string_literal: true

module WorkloadPaths
  class Path3696
    INDEX = 3696
    MODEL_OFFSETS = [95, 22, 137, 186, 199, 144].freeze
    SALT = 23797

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
