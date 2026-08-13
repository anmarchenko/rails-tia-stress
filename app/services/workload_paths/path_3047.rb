# frozen_string_literal: true

module WorkloadPaths
  class Path3047
    INDEX = 3047
    MODEL_OFFSETS = [28, 53, 46, 27, 116, 89, 104].freeze
    SALT = 23105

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
