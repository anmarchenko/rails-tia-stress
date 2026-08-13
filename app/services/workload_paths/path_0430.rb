# frozen_string_literal: true

module WorkloadPaths
  class Path0430
    INDEX = 430
    MODEL_OFFSETS = [0, 29, 143, 18, 168, 73, 54, 28].freeze
    SALT = 11472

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
