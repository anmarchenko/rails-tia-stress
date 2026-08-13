# frozen_string_literal: true

module WorkloadPaths
  class Path0885
    INDEX = 885
    MODEL_OFFSETS = [190, 30, 126, 43, 14, 72, 77, 84, 132, 188, 90, 74].freeze
    SALT = 68012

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
