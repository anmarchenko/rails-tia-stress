# frozen_string_literal: true

module WorkloadPaths
  class Path5821
    INDEX = 5821
    MODEL_OFFSETS = [171, 96, 1, 37, 98, 80, 77, 31, 20, 116, 46, 130].freeze
    SALT = 83366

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
