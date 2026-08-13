# frozen_string_literal: true

module WorkloadPaths
  class Path2528
    INDEX = 2528
    MODEL_OFFSETS = [5, 54, 11, 166, 31, 53, 127, 185, 134, 133, 91].freeze
    SALT = 87807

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
