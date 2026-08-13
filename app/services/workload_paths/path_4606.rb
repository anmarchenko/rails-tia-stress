# frozen_string_literal: true

module WorkloadPaths
  class Path4606
    INDEX = 4606
    MODEL_OFFSETS = [83, 158, 199, 15, 140, 40, 5, 12, 98, 180, 1].freeze
    SALT = 78018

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
