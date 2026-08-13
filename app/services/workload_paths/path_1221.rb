# frozen_string_literal: true

module WorkloadPaths
  class Path1221
    INDEX = 1221
    MODEL_OFFSETS = [29, 2, 35, 91, 51, 145, 73, 20, 70, 74].freeze
    SALT = 22326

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
