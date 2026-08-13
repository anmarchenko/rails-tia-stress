# frozen_string_literal: true

module WorkloadPaths
  class Path4306
    INDEX = 4306
    MODEL_OFFSETS = [10, 98, 150, 105, 103, 46, 118, 23, 174, 157, 114, 96].freeze
    SALT = 88693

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
