# frozen_string_literal: true

module WorkloadPaths
  class Path0449
    INDEX = 449
    MODEL_OFFSETS = [84, 145, 39, 11, 128, 83, 35, 150, 70, 197, 48].freeze
    SALT = 51344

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
