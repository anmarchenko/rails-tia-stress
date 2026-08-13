# frozen_string_literal: true

module WorkloadPaths
  class Path2959
    INDEX = 2959
    MODEL_OFFSETS = [77, 88, 158, 43, 11].freeze
    SALT = 26783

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
