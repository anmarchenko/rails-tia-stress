# frozen_string_literal: true

module WorkloadPaths
  class Path0172
    INDEX = 172
    MODEL_OFFSETS = [38, 178, 171].freeze
    SALT = 95305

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
