# frozen_string_literal: true

module WorkloadPaths
  class Path4638
    INDEX = 4638
    MODEL_OFFSETS = [131, 58, 79, 160, 60, 53, 37, 186, 157, 28].freeze
    SALT = 18880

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
