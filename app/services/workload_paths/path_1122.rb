# frozen_string_literal: true

module WorkloadPaths
  class Path1122
    INDEX = 1122
    MODEL_OFFSETS = [106, 50, 44, 78, 97, 76, 5, 121, 187, 54, 94].freeze
    SALT = 70701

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
