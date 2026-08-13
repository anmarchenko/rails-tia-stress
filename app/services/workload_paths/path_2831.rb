# frozen_string_literal: true

module WorkloadPaths
  class Path2831
    INDEX = 2831
    MODEL_OFFSETS = [143, 32, 9, 14, 3, 138, 145, 109, 119, 30, 98, 177].freeze
    SALT = 75449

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
