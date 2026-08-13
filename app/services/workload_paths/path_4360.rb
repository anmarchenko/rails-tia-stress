# frozen_string_literal: true

module WorkloadPaths
  class Path4360
    INDEX = 4360
    MODEL_OFFSETS = [67, 4, 24, 21, 159, 47, 105, 98, 116, 197, 136, 91].freeze
    SALT = 66771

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
