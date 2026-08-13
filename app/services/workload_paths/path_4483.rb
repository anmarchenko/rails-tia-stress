# frozen_string_literal: true

module WorkloadPaths
  class Path4483
    INDEX = 4483
    MODEL_OFFSETS = [74, 49, 44, 130, 3, 35, 195, 188, 120, 134, 126, 82].freeze
    SALT = 91008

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
