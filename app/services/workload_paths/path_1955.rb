# frozen_string_literal: true

module WorkloadPaths
  class Path1955
    INDEX = 1955
    MODEL_OFFSETS = [30, 156, 163, 2, 133, 146, 154].freeze
    SALT = 43379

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
