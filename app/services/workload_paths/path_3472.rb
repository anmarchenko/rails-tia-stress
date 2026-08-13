# frozen_string_literal: true

module WorkloadPaths
  class Path3472
    INDEX = 3472
    MODEL_OFFSETS = [157, 122, 110, 128, 186, 134, 158, 51, 71, 59, 177].freeze
    SALT = 90734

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
