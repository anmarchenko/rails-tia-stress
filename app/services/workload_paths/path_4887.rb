# frozen_string_literal: true

module WorkloadPaths
  class Path4887
    INDEX = 4887
    MODEL_OFFSETS = [194, 59, 86, 141, 130].freeze
    SALT = 81301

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
