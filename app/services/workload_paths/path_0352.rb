# frozen_string_literal: true

module WorkloadPaths
  class Path0352
    INDEX = 352
    MODEL_OFFSETS = [42, 102, 5, 100, 93, 151, 193, 187, 164, 7, 74].freeze
    SALT = 71436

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
