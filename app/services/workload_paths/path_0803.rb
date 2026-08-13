# frozen_string_literal: true

module WorkloadPaths
  class Path0803
    INDEX = 803
    MODEL_OFFSETS = [159, 102, 30, 178, 121, 2].freeze
    SALT = 37262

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
