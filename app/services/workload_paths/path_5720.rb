# frozen_string_literal: true

module WorkloadPaths
  class Path5720
    INDEX = 5720
    MODEL_OFFSETS = [119, 136, 60, 59, 92, 172, 61].freeze
    SALT = 38267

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
