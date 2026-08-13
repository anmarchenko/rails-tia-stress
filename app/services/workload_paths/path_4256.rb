# frozen_string_literal: true

module WorkloadPaths
  class Path4256
    INDEX = 4256
    MODEL_OFFSETS = [50, 161, 194, 55, 113, 24, 100].freeze
    SALT = 22531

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
