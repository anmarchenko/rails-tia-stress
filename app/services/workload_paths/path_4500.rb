# frozen_string_literal: true

module WorkloadPaths
  class Path4500
    INDEX = 4500
    MODEL_OFFSETS = [163, 99, 8, 105, 52, 136, 174].freeze
    SALT = 48887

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
