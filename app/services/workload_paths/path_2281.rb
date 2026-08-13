# frozen_string_literal: true

module WorkloadPaths
  class Path2281
    INDEX = 2281
    MODEL_OFFSETS = [80, 30, 125, 68, 73, 166, 102].freeze
    SALT = 64782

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
