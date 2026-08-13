# frozen_string_literal: true

module WorkloadPaths
  class Path4646
    INDEX = 4646
    MODEL_OFFSETS = [124, 121, 10, 45, 119, 118, 144, 101].freeze
    SALT = 76176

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
