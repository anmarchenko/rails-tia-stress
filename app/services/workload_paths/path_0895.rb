# frozen_string_literal: true

module WorkloadPaths
  class Path0895
    INDEX = 895
    MODEL_OFFSETS = [15, 49, 133, 116, 94, 152, 138, 35].freeze
    SALT = 25731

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
