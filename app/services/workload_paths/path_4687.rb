# frozen_string_literal: true

module WorkloadPaths
  class Path4687
    INDEX = 4687
    MODEL_OFFSETS = [103, 29, 12, 106, 86, 38, 67].freeze
    SALT = 79381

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
