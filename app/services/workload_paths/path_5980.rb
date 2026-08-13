# frozen_string_literal: true

module WorkloadPaths
  class Path5980
    INDEX = 5980
    MODEL_OFFSETS = [167, 199, 179, 45, 69, 164].freeze
    SALT = 93978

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
