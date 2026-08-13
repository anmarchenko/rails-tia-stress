# frozen_string_literal: true

module WorkloadPaths
  class Path4243
    INDEX = 4243
    MODEL_OFFSETS = [17, 39, 188, 18, 42, 63, 174, 85, 114, 194, 100, 154].freeze
    SALT = 23685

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
