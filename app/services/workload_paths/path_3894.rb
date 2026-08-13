# frozen_string_literal: true

module WorkloadPaths
  class Path3894
    INDEX = 3894
    MODEL_OFFSETS = [159, 83, 93, 22, 76, 179, 137].freeze
    SALT = 76086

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
