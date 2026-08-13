# frozen_string_literal: true

module WorkloadPaths
  class Path4078
    INDEX = 4078
    MODEL_OFFSETS = [77, 121, 54, 150, 86].freeze
    SALT = 90250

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
