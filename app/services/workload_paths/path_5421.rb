# frozen_string_literal: true

module WorkloadPaths
  class Path5421
    INDEX = 5421
    MODEL_OFFSETS = [85, 143, 56, 27, 1, 20, 43, 129, 133].freeze
    SALT = 35813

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
