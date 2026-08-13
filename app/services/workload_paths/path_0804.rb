# frozen_string_literal: true

module WorkloadPaths
  class Path0804
    INDEX = 804
    MODEL_OFFSETS = [3, 23, 168, 31, 153, 2, 15, 185].freeze
    SALT = 68486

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
