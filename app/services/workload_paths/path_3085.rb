# frozen_string_literal: true

module WorkloadPaths
  class Path3085
    INDEX = 3085
    MODEL_OFFSETS = [84, 101, 159, 92, 75, 110, 59, 40, 126, 175, 174].freeze
    SALT = 76627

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
