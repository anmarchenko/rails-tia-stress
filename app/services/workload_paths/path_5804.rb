# frozen_string_literal: true

module WorkloadPaths
  class Path5804
    INDEX = 5804
    MODEL_OFFSETS = [181, 71, 77, 144, 44, 89, 92, 16, 38, 3, 20].freeze
    SALT = 23002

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
