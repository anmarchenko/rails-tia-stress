# frozen_string_literal: true

module WorkloadPaths
  class Path4022
    INDEX = 4022
    MODEL_OFFSETS = [21, 59, 164, 144, 195, 124, 171, 85, 151, 47].freeze
    SALT = 34618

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
