# frozen_string_literal: true

module WorkloadPaths
  class Path4126
    INDEX = 4126
    MODEL_OFFSETS = [188, 38, 162, 70, 193, 11, 125, 36].freeze
    SALT = 37988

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
