# frozen_string_literal: true

module WorkloadPaths
  class Path5262
    INDEX = 5262
    MODEL_OFFSETS = [143, 35, 180, 61, 11, 113, 193, 44, 50].freeze
    SALT = 48646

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
