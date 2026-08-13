# frozen_string_literal: true

module WorkloadPaths
  class Path4116
    INDEX = 4116
    MODEL_OFFSETS = [130, 164, 67, 69, 31, 115].freeze
    SALT = 76369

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
