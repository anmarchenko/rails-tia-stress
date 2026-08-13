# frozen_string_literal: true

module WorkloadPaths
  class Path5135
    INDEX = 5135
    MODEL_OFFSETS = [99, 23, 188, 134, 5, 158, 46, 165].freeze
    SALT = 72494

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
