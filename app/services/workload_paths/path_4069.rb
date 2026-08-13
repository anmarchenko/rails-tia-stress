# frozen_string_literal: true

module WorkloadPaths
  class Path4069
    INDEX = 4069
    MODEL_OFFSETS = [5, 70, 187, 68, 189, 95, 32, 33, 164].freeze
    SALT = 73601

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
