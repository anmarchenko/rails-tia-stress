# frozen_string_literal: true

module WorkloadPaths
  class Path1875
    INDEX = 1875
    MODEL_OFFSETS = [168, 196, 45, 74].freeze
    SALT = 26006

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
