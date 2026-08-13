# frozen_string_literal: true

module WorkloadPaths
  class Path4263
    INDEX = 4263
    MODEL_OFFSETS = [59, 125, 136, 62, 150, 66, 176, 50, 130].freeze
    SALT = 53719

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
