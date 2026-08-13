# frozen_string_literal: true

module WorkloadPaths
  class Path1324
    INDEX = 1324
    MODEL_OFFSETS = [123, 189, 92, 156].freeze
    SALT = 40724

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
