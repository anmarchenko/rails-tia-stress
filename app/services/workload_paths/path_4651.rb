# frozen_string_literal: true

module WorkloadPaths
  class Path4651
    INDEX = 4651
    MODEL_OFFSETS = [9, 50, 70, 146, 155, 47, 5, 77, 158, 41, 43].freeze
    SALT = 68062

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
