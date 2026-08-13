# frozen_string_literal: true

module WorkloadPaths
  class Path1587
    INDEX = 1587
    MODEL_OFFSETS = [3, 186, 127, 136, 118, 134, 51, 22, 189, 110].freeze
    SALT = 56957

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
