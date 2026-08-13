# frozen_string_literal: true

module WorkloadPaths
  class Path5004
    INDEX = 5004
    MODEL_OFFSETS = [155, 167, 111, 3, 122, 28].freeze
    SALT = 59382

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
