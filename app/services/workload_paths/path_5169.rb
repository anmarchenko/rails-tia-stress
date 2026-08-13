# frozen_string_literal: true

module WorkloadPaths
  class Path5169
    INDEX = 5169
    MODEL_OFFSETS = [50, 80, 168, 155, 83, 119, 49, 196, 8, 136].freeze
    SALT = 10387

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
