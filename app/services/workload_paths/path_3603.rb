# frozen_string_literal: true

module WorkloadPaths
  class Path3603
    INDEX = 3603
    MODEL_OFFSETS = [28, 39, 31, 125, 195, 19, 2, 142, 116, 96, 21, 174].freeze
    SALT = 55202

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
