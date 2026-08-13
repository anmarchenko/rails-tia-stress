# frozen_string_literal: true

module WorkloadPaths
  class Path0792
    INDEX = 792
    MODEL_OFFSETS = [179, 187, 111, 28, 194, 159, 136, 186, 119, 191].freeze
    SALT = 59422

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
