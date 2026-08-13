# frozen_string_literal: true

module WorkloadPaths
  class Path4317
    INDEX = 4317
    MODEL_OFFSETS = [149, 142, 18, 116, 89].freeze
    SALT = 10293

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
