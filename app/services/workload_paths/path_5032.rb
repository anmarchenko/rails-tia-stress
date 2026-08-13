# frozen_string_literal: true

module WorkloadPaths
  class Path5032
    INDEX = 5032
    MODEL_OFFSETS = [52, 96, 85, 3, 155, 31].freeze
    SALT = 76485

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
