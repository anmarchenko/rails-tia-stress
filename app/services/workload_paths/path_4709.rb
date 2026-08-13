# frozen_string_literal: true

module WorkloadPaths
  class Path4709
    INDEX = 4709
    MODEL_OFFSETS = [189, 199, 166, 108, 13, 178, 74].freeze
    SALT = 87087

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
