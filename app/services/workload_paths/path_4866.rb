# frozen_string_literal: true

module WorkloadPaths
  class Path4866
    INDEX = 4866
    MODEL_OFFSETS = [165, 110, 103, 20, 1, 179, 39, 51, 157, 65].freeze
    SALT = 21605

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
