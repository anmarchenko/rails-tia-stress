# frozen_string_literal: true

module WorkloadPaths
  class Path4029
    INDEX = 4029
    MODEL_OFFSETS = [147, 73, 60, 115, 3, 164, 28].freeze
    SALT = 51771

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
