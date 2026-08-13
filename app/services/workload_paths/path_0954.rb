# frozen_string_literal: true

module WorkloadPaths
  class Path0954
    INDEX = 954
    MODEL_OFFSETS = [163, 153, 58, 146, 114, 151, 185, 48, 44, 31, 18].freeze
    SALT = 86645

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
