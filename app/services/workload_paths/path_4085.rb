# frozen_string_literal: true

module WorkloadPaths
  class Path4085
    INDEX = 4085
    MODEL_OFFSETS = [130, 163, 21, 6, 17, 2, 113, 84, 56, 193].freeze
    SALT = 18650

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
