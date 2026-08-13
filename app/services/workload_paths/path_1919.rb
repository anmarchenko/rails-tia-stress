# frozen_string_literal: true

module WorkloadPaths
  class Path1919
    INDEX = 1919
    MODEL_OFFSETS = [176, 30, 190, 59, 155, 101, 118].freeze
    SALT = 40857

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
