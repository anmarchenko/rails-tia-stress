# frozen_string_literal: true

module WorkloadPaths
  class Path0593
    INDEX = 593
    MODEL_OFFSETS = [110, 47, 144, 192, 145, 189, 190, 39, 93].freeze
    SALT = 25680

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
